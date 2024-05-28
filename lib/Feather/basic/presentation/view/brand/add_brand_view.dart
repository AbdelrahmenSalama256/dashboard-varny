
import 'dart:io';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/brand_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddBrandView extends StatefulWidget {
  final BrandModel brandModel;
  final bool isEdit;
   const AddBrandView({Key? key, required this.brandModel, required this.isEdit}) : super(key: key);

  @override
  State<AddBrandView> createState() => _AddBrandViewState();
}

class _AddBrandViewState extends State<AddBrandView> {
  final TextEditingController titleArController=TextEditingController();
  final TextEditingController titleEnController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  FocusNode titleArFocus=FocusNode();
  FocusNode titleEnFocus=FocusNode();

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).removeBrandImage();
    if(widget.isEdit){
      titleArController.text = widget.brandModel.brandNameAr??'';
      titleEnController.text = widget.brandModel.brandNameEn??'';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text(widget.isEdit ?'Update Brand' :'Add Brand'),
      ),
      body: BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit=BasicCubit.get(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(SizeData.s20),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: kForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      width: Unit(context).getWidthSize*0.27,
                      height: Unit(context).getWidthSize*0.27,
                      child: Stack(
                        children: [
                          Container(
                            width: Unit(context).getWidthSize*0.25,
                            height: Unit(context).getWidthSize*0.26,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: ColorData.gray6Color
                                )
                            ),
                            child:

                            cubit.brandImage==null?
                            widget.isEdit?
                            CacheImageCustom(image: '${ConstantData.baseImage}${widget.brandModel.brandImg??''}',)

                                :Center(
                              child: Icon(Icons.image_aspect_ratio_rounded,size: SizeData.s30),
                            )
                                : Image.file(cubit.brandImage!,fit: BoxFit.fill,
                            ),
                          ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: ()async{
                                XFile? picked=await ImagePicker().pickImage(source: ImageSource.gallery,maxHeight: 1080,maxWidth: 1080);
                                if(picked !=null){
                                  cubit.selectBrandImage(File(picked.path));
                                }
                              },
                              child: Container(
                                height: Unit(context).getWidthSize*0.08,
                                width: Unit(context).getWidthSize*0.08,
                                decoration:BoxDecoration(
                                  color: ColorData.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child:Center(
                                  child:Icon(cubit.brandImage == null ? Icons.add : Icons.edit,color: ColorData.whiteColor),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: SizeData.s20,),

                  Text('Arabic Title',style: Styles.textStyle16.copyWith(
                      fontSize: Unit(context).getWidthSize*0.032,
                      color: ColorData.blackColor,
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleArController,
                    focusNode: titleArFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(titleEnFocus),
                    inputType: TextInputType.text,
                    labelText:'Arabic Title',
                  ),
                  SizedBox(height: SizeData.s15,),


                  Text('English Title',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleEnController,
                    focusNode: titleEnFocus,
                    inputType: TextInputType.text,
                    labelText: 'English Title',
                  ),
                  SizedBox(height: SizeData.s15,),



                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddBrandState || state is LeadingEditBrandState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text: widget.isEdit ? 'Update Brand': 'Add Brand',
                      fct: (){
                    if(kForm.currentState!.validate()){
                        if( widget.isEdit){
                          cubit.editBrand(
                              idBrand: widget.brandModel.id.toString(),
                              titleAr: titleArController.text,
                              titleEn: titleEnController.text);
                        }else{
                          if(cubit.brandImage !=null){
                            cubit.addBrand(titleAr: titleArController.text,
                                titleEn: titleEnController.text);
                          }else{
                            showErrorToast(context: context,msg: 'Please Select Image');
                          }
                        }
                    }
                  }),
                  SizedBox(height: SizeData.s20,),
                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessAddBrandState){
            Navigator.of(context).pop();
          }else if(state is ErrorAddBrandState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is SuccessEditBrandState){
            Navigator.of(context).pop();
          }else if(state is ErrorEditBrandState){
            showErrorToast(context: context,msg: 'Error Update');
          }

        },
      ),
    );
  }
}
