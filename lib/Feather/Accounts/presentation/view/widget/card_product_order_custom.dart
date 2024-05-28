/*

import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:ui' as ui;

class CardBasketCustom extends StatelessWidget {
  final LocaleDateOrder orderModel;
  const CardBasketCustom({Key? key, required this.orderModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit =AccountsCubit.get(context);
      return Container(
        margin: EdgeInsets.symmetric(vertical: SizeData.s10),
        padding: EdgeInsets.symmetric(horizontal: SizeData.s10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(SizeData.s10),
              child: CacheImageCustom(
                image: '${ConstantData.baseImage}${orderModel.localeDateProduct?.productImg??''}',
                width: Unit(context).getWidthSize*0.225,
                height:  Unit(context).getWidthSize*0.225,
                //boxFit: BoxFit.fill,
              ),
            ),
            SizedBox(width: SizeData.s20,),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.locale == const Locale('ar')?orderModel.localeDateProduct?.nameAr??'' : orderModel.localeDateProduct?.nameEn??'',style: Styles.textStyle70.copyWith(
                      color: ColorData.blackColor,
                      fontWeight: FontWeightStyles.medium,
                      fontSize: Unit(context).getWidthSize*0.035,
                      fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s5,),
                */
/*  Text(context.locale == const Locale('ar')?orderModel.productModel.descriptionAr??'' : orderModel.productModel.descriptionEn??'',style: Styles.textStyle70.copyWith(
                      color: ColorData.blackColor,
                      fontWeight: FontWeightStyles.regular,
                      fontSize: Unit(context).getWidthSize*0.027,
                      fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),overflow: TextOverflow.ellipsis,softWrap: true,maxLines: 2),
                  SizedBox(height: SizeData.s10,),*//*

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(((orderModel.qty??0) * ((orderModel.localeDateProduct?.discount??0)<=0 ? (orderModel.localeDateProduct?.price??0) : (orderModel.localeDateProduct?.finalPrice??0))).toStringAsFixed(2),
                        style: Styles.textStyle16.copyWith(
                            fontSize: Unit(context).getWidthSize*0.035,
                            fontWeight: FontWeightStyles.bold,
                            color: ColorData.blackColor,
                            fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                        ),),

                      Directionality(
                        textDirection: ui.TextDirection.ltr,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: (){
                                  cubit.removeQty(idProduct: orderModel.localeDateProduct.id??-1 , product: orderModel.localeDateProduct);
                                }, icon: Icon(Icons.remove,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08)),
                            SizedBox(width: SizeData.s35,),


                            Text('${orderModel.qty}'
                                ,style: Styles.textStyle16.copyWith(
                                color: ColorData.blackColor,
                                fontSize: Unit(context).getWidthSize*0.035,
                                fontWeight: FontWeightStyles.medium
                            )),
                            SizedBox(width: SizeData.s35,),
                            IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: (){
                                  if((orderModel.localeDateProduct.stocks??0) >0){
                                    cubit.addQty(idProduct: orderModel.localeDateProduct.id??-1,product:orderModel.localeDateProduct );
                                  }
                                }, icon: Icon(Icons.add,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08))

                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: SizeData.s5,),

          ],
        ),
      );
    });
  }
}
*/
