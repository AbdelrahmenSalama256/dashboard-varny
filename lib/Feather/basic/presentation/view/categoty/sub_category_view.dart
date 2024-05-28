

import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import '../../../../../Core/unit/font_weiget_data.dart';

class SubCategoryView extends StatefulWidget {
  const SubCategoryView({Key? key}) : super(key: key);

  @override
  State<SubCategoryView> createState() => _SubCategoryViewState();
}

class _SubCategoryViewState extends State<SubCategoryView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getSubCategory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
            appBar: AppBar(
              title: const Text('Sub Category'),
              actions: [
                InkWell(
                    onTap: (){
                      GoRouter.of(context).push(AppRouter.kAddSubCategoryView,
                          extra: {
                            'CategoryModel':DateCategoryModel(),
                            'IsEdit':false
                          });
                    },
                    child: const Icon(Icons.add)),
                SizedBox(width: SizeData.s20,)
              ],
            ),
            body:  Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: SizeData.s10,),
                TotalCustom(total: cubit.subcategoryList.length),
                SizedBox(height: SizeData.s10,),

                (state is LeadingGetSubCategoryState || state is LeadingDeleteSubCategoryState)?
                const LoadingAppCustom():
                Expanded(
                  child: ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      itemCount: cubit.subcategoryList.length,
                      itemBuilder: (context,index){
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: InkWell(
                            onTap: (){
                              GoRouter.of(context).push(AppRouter.kAddSubCategoryView,
                                  extra: {
                                    'CategoryModel':cubit.subcategoryList[index],
                                    'IsEdit':true
                                  });
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          /*CacheImageCustom(image: '${ConstantData.baseImage}${cubit.subcategoryList[index].categoryImg??''}',
                                            height: Unit(context).getWidthSize*0.25,
                                            width: Unit(context).getWidthSize*0.25,),
                                          SizedBox(width: SizeData.s15,),*/
                                          Expanded(child: Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('Name En : ${cubit.subcategoryList[index].categoryNameEn??''}',style: Styles.textStyle16.copyWith(
                                                  color: ColorData.blackColor.withOpacity(0.7),
                                                  fontSize: Unit(context).getWidthSize*0.045,
                                                  fontWeight: FontWeightStyles.semiBold
                                                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                              )),
                                              SizedBox(height: SizeData.s10,),

                                              Text('Name Ar : ${cubit.subcategoryList[index].categoryNameAr??''}',style: Styles.textStyle16.copyWith(
                                                  color: ColorData.blackColor.withOpacity(0.7),
                                                  fontSize: Unit(context).getWidthSize*0.045,
                                                  fontWeight: FontWeightStyles.semiBold
                                                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                              )),
                                            ],
                                          )),
                                          SizedBox(width: SizeData.s20,),
                                          InkWell(
                                            onTap: (){
                                              showDialog(context: context,
                                                  barrierDismissible: false,
                                                  builder: (context){
                                                    return Dialogs.showDefaultDialog(
                                                        title: 'Delete Sub Category',
                                                        context: context,
                                                        subTitle: 'You Sure Delete Sub Category',
                                                        fun: (){
                                                          cubit.deleteSubCategory(idSubCategory: cubit.subcategoryList[index].id.toString());
                                                          Navigator.pop(context);
                                                        });
                                                  });
                                            },
                                            child: Icon(IconlyLight.delete,
                                              color: ColorData.primaryColor,
                                              size: Unit(context).getWidthSize*0.1,),
                                          )
                                        ],
                                      ),
                                      SizedBox(height: SizeData.s10,),

                                      Text('Parent Category :',style: Styles.textStyle16.copyWith(
                                          color: ColorData.primaryColor.withOpacity(0.7),
                                          fontSize: Unit(context).getWidthSize*0.045,
                                          fontWeight: FontWeightStyles.semiBold
                                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                      )),

                                      SizedBox(height: SizeData.s10,),

                                      Text('${cubit.subcategoryList[index].parentCategory?.categoryNameEn??''}  --  ${cubit.subcategoryList[index].parentCategory?.categoryNameAr??''}',style: Styles.textStyle16.copyWith(
                                          color: ColorData.blackColor.withOpacity(0.7),
                                          fontSize: Unit(context).getWidthSize*0.045,
                                          fontWeight: FontWeightStyles.semiBold
                                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                      )),

                                      SizedBox(height: SizeData.s10,),
                                    ],
                                  ),
                                ),

                                Divider(color: ColorData.blackColor,indent: 2),
                              ],
                            ),
                          ),
                        );
                      }),
                )

              ],
            ),
          );
        },
        listener: (context,state){

        });
  }
}
