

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
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddCategoryView extends StatefulWidget {
  final DateCategoryModel categoryModel;
  final bool isEdit;
  const AddCategoryView({Key? key, required this.categoryModel, required this.isEdit}) : super(key: key);

  @override
  State<AddCategoryView> createState() => _AddCategoryViewState();
}

class _AddCategoryViewState extends State<AddCategoryView> {
  final TextEditingController titleArController=TextEditingController();
  final TextEditingController titleEnController=TextEditingController();
  final TextEditingController sortOrderController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  FocusNode titleArFocus=FocusNode();
  FocusNode titleEnFocus=FocusNode();
  FocusNode sortOrderFocus=FocusNode();

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).removeCategoryImage();
    if(widget.isEdit){
      titleArController.text = widget.categoryModel.categoryNameAr??'';
      titleEnController.text = widget.categoryModel.categoryNameEn??'';
      sortOrderController.text = (widget.categoryModel.sortOrder??-1).toString();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text(widget.isEdit ?'Update Category' :'Add Category'),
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

                            cubit.categoryImage==null?
                            widget.isEdit?
                            CacheImageCustom(image: '${ConstantData.baseImage}${widget.categoryModel.categoryImg??''}',)

                                :Center(
                              child: Icon(Icons.image_aspect_ratio_rounded,size: SizeData.s30),
                            )
                                : Image.file(cubit.categoryImage!,fit: BoxFit.fill,
                            ),
                          ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: ()async{
                                XFile? picked=await ImagePicker().pickImage(source: ImageSource.gallery,maxHeight: 1080,maxWidth: 1080);
                                if(picked !=null){
                                  cubit.selectCategoryImage(File(picked.path));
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
                                  child:Icon(cubit.categoryImage == null ? Icons.add : Icons.edit,color: ColorData.whiteColor),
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
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(sortOrderFocus),
                    inputType: TextInputType.text,
                    labelText: 'English Title',
                  ),
                  SizedBox(height: SizeData.s15,),

                  Text('Sort Number',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: sortOrderController,
                    focusNode: sortOrderFocus,
                    inputType: TextInputType.number,
                    labelText: 'Sort Number',
                  ),
                  SizedBox(height: SizeData.s15,),



                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddCategoryState || state is LeadingEditCategoryState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text: widget.isEdit ? 'Update Category': 'Add Category',
                      fct: (){
                        if(kForm.currentState!.validate()){
                            if( widget.isEdit){
                              cubit.editCategory(
                                  idCategory: widget.categoryModel.id.toString(),
                                  titleAr: titleArController.text,
                                  titleEn: titleEnController.text,
                                  sortOrder: sortOrderController.text,
                              );
                            }else{
                             if(cubit.categoryImage !=null){
                               cubit.addCategory(
                                   titleAr: titleArController.text,
                                   titleEn: titleEnController.text,
                                   sortOrder: sortOrderController.text,
                               );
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
          if(state is SuccessAddCategoryState){
            Navigator.of(context).pop();
          }else if(state is ErrorAddCategoryState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is SuccessEditCategoryState){
            Navigator.of(context).pop();
          }else if(state is ErrorEditCategoryState){
            showErrorToast(context: context,msg: 'Error Update');
          }

        },
      ),
    );
  }
}
