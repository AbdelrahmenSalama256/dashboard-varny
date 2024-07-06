
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class AddSubCategoryView extends StatefulWidget {
  final DateCategoryModel categoryModel;
  final bool isEdit;
  const AddSubCategoryView({Key? key, required this.categoryModel, required this.isEdit}) : super(key: key);

  @override
  State<AddSubCategoryView> createState() => _AddSubCategoryViewState();
}

class _AddSubCategoryViewState extends State<AddSubCategoryView> {
  final TextEditingController titleArController=TextEditingController();
  final TextEditingController titleEnController=TextEditingController();
  final TextEditingController sortOrderController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  FocusNode titleArFocus=FocusNode();
  FocusNode titleEnFocus=FocusNode();
  FocusNode sortOrderFocus=FocusNode();

  String ? idParent;

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).removeSubCategoryImage();
    BlocProvider.of<BasicCubit>(context).getCategory();
    if(widget.isEdit){
      titleArController.text = widget.categoryModel.categoryNameAr??'';
      titleEnController.text = widget.categoryModel.categoryNameEn??'';
      sortOrderController.text = (widget.categoryModel.sortNumberSub??-1).toString();
      idParent = widget.categoryModel.parentId.toString();
    }
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text(widget.isEdit ?'Update Sub Category' :'Add Sub Category'),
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
                 /* Center(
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

                            cubit.subcategoryImage==null?
                            widget.isEdit?
                            CacheImageCustom(image: '${ConstantData.baseImage}${widget.categoryModel.categoryImg??''}',)

                                :Center(
                              child: Icon(Icons.image_aspect_ratio_rounded,size: SizeData.s30),
                            )
                                : Image.file(cubit.subcategoryImage!,fit: BoxFit.fill,
                            ),
                          ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: ()async{
                                XFile? picked=await ImagePicker().pickImage(source: ImageSource.gallery,maxHeight: 1080,maxWidth: 1080);
                                if(picked !=null){
                                  cubit.selectSubCategoryImage(File(picked.path));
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
                                  child:Icon(cubit.subcategoryImage == null ? Icons.add : Icons.edit,color: ColorData.whiteColor),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: SizeData.s20,),*/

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


                  SizedBox(height: SizeData.s20,),

                  Text('Main Category',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetCategoryState)?
                  const LoadingAppCustom():
                  DropdownCustom(
                    value: idParent,
                    items: [
                      ...cubit.categoryList.map((e){
                        return DropdownMenuItem(
                            value: e.id.toString(),
                            child: Text('${e.categoryNameEn} || ${e.categoryNameAr}',)
                        );}),
                    ],
                      onChanged: (val){
                        idParent= val.toString();
                        setState(() {});
                      }

                  ),

                  SizedBox(height: SizeData.s15,),



                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddSubCategoryState || state is LeadingEditSubCategoryState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text: widget.isEdit ? 'Update Sub Category': 'Add Sub Category',
                      fct: (){
                        if(kForm.currentState!.validate()){
                            if( widget.isEdit){
                              cubit.editSubCategory(
                                  parentId: int.parse(idParent!),
                                  idSubCategory: widget.categoryModel.id.toString(),
                                  titleAr: titleArController.text,
                                  sortOrder: sortOrderController.text,
                                  titleEn: titleEnController.text);
                            }else{
                                cubit.addSubCategory(
                                    parentId: int.parse(idParent!),
                                    titleAr: titleArController.text,
                                    sortOrder: sortOrderController.text,
                                    titleEn: titleEnController.text);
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
          if(state is SuccessAddSubCategoryState){
            Navigator.of(context).pop();
          }else if(state is ErrorAddSubCategoryState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is SuccessEditSubCategoryState){
            Navigator.of(context).pop();
          }else if(state is ErrorEditSubCategoryState){
            showErrorToast(context: context,msg: 'Error Update');
          }

        },
      ),
    );
  }
}
