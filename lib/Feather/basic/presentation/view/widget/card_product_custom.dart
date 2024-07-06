

import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';

class CardProductCustom extends StatelessWidget {
  final ProductModel productModel;
  final String pageName;
  String ? id;
  bool ? isNotShowDelete;
  CardProductCustom({Key? key, required this.productModel, required this.pageName , this.id , this.isNotShowDelete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
      child: InkWell(
        onTap: (){
          GoRouter.of(context).push(AppRouter.kAddProductView,
              extra: {
                'ProductModel':productModel,
                'IsEdit':true,
                'Id':id??'',
                'PageName':pageName,
              });

        },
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
                CacheImageCustom(image: '${ConstantData.baseImage}${productModel.productImg??''}',
                  height: Unit(context).getWidthSize*0.25,
                  width: Unit(context).getWidthSize*0.25,),
                SizedBox(width: SizeData.s15,),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(productModel.nameEn??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.04,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                    SizedBox(height: SizeData.s10,),

                    Text(productModel.nameAr??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.04,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                  ],
                )),
              ],
            ),
            SizedBox(height: SizeData.s10,),
            Text('Bar-Code : ${productModel.barCode??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text('in Qty : ${productModel.inQty.toString()??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text('out Qty : ${productModel.outQty.toString()??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text('Stock : ${productModel.stocks.toString()??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text('Sales Price : ${productModel.price??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),

            ((productModel.discount??0) !=0)?
            Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.start,
             mainAxisSize: MainAxisSize.min,
             children: [
               Text('Discount : ${productModel.discount??'0'} %',style: Styles.textStyle16.copyWith(
                   color: ColorData.primaryColor,
                   fontSize: Unit(context).getWidthSize*0.04,
                   fontWeight: FontWeightStyles.semiBold
                 //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
               )),
               SizedBox(height: SizeData.s10,),
               Text('Start Discount : ${productModel.discountStart??''}',style: Styles.textStyle16.copyWith(
                   color: ColorData.blackColor.withOpacity(0.7),
                   fontSize: Unit(context).getWidthSize*0.04,
                   fontWeight: FontWeightStyles.semiBold
                 //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
               )),
               SizedBox(height: SizeData.s10,),

               Text('End Discount : ${productModel.discountEnd??''}',style: Styles.textStyle16.copyWith(
                   color: ColorData.blackColor.withOpacity(0.7),
                   fontSize: Unit(context).getWidthSize*0.04,
                   fontWeight: FontWeightStyles.semiBold
                 //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
               )),
               SizedBox(height: SizeData.s10,),
             ],
           ):Container(),

            Text('Final Price : ${productModel.finalPrice??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.primaryColor,
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
           /* SizedBox(height: SizeData.s10,),
            Text('Offer : ${(((productModel.discount??0)/(productModel.price??0))*100).toStringAsFixed(2)}%',style: Styles.textStyle16.copyWith(
                color: ColorData.primaryColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),*/

            SizedBox(height: SizeData.s10,),
            (isNotShowDelete??false || (productModel.stocks??0)>0)?
            Container():
            Column(
              children: [
                MainButtonCustom(text: 'Delete',fct: (){
                  showDialog(context: context,
                      barrierDismissible: false,
                      builder: (context){
                        return Dialogs.showDefaultDialog(
                            title: 'Delete Product',
                            context: context,
                            subTitle: 'You Sure Delete Product',
                            fun: (){
                              BlocProvider.of<BasicCubit>(context).deleteProduct(
                                  id: id,
                                  idProduct: productModel.id.toString(),
                                  pageName: pageName);
                              Navigator.pop(context);
                            });
                      });

                }),
                SizedBox(height: SizeData.s10,),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
