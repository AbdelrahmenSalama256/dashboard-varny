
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
import 'package:dasboard_varny/Feather/basic/data/model/brand_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';

import '../../../../../Core/unit/font_weiget_data.dart';

class BrandView extends StatefulWidget {
  const BrandView({Key? key}) : super(key: key);

  @override
  State<BrandView> createState() => _BrandViewState();
}

class _BrandViewState extends State<BrandView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getBrand();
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
              title: const Text('Brands'),
              actions: [
                InkWell(
                    onTap: (){
                      GoRouter.of(context).push(AppRouter.kAddBrandView,
                      extra: {
                        'BrandModel':BrandModel(),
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
                TotalCustom(total: cubit.brandList.length),
                SizedBox(height: SizeData.s10,),
                (state is LeadingGetBrandState || state is LeadingDeleteBrandState)?
                const LoadingAppCustom():
                Expanded(
                  child: ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      itemCount: cubit.brandList.length,
                      itemBuilder: (context,index){
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: InkWell(
                            onTap: (){
                              GoRouter.of(context).push(AppRouter.kAddBrandView,
                                  extra: {
                                    'BrandModel':cubit.brandList[index],
                                    'IsEdit':true
                                  });
                            },
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CacheImageCustom(image: '${ConstantData.baseImage}${cubit.brandList[index].brandImg??''}',
                                        height: Unit(context).getWidthSize*0.25,
                                        width: Unit(context).getWidthSize*0.25,),
                                      SizedBox(width: SizeData.s15,),
                                      Expanded(child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(cubit.brandList[index].brandNameEn??'',style: Styles.textStyle16.copyWith(
                                              color: ColorData.blackColor.withOpacity(0.7),
                                              fontSize: Unit(context).getWidthSize*0.045,
                                              fontWeight: FontWeightStyles.semiBold
                                            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                          )),
                                          SizedBox(height: SizeData.s10,),

                                          Text(cubit.brandList[index].brandNameAr??'',style: Styles.textStyle16.copyWith(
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
                                                    title: 'Delete Brand',
                                                    context: context,
                                                    subTitle: 'You Sure Delete Brand',
                                                    fun: (){
                                                      cubit.deleteBrand(idBanner: cubit.brandList[index].id.toString());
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
                                ),
                                SizedBox(height: SizeData.s10,),
                                Divider(color: ColorData.blackColor,indent: 2),
                              ],
                            ),
                          ),
                        );
                      }),
                ),
              ],
            )
          );
        },
        listener: (context,state){

        });
  }
}
