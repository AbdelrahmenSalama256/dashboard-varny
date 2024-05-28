
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:flutter/material.dart';

class DetailsProductView extends StatelessWidget {
  final ProductModel productModel;
  const DetailsProductView({Key? key, required this.productModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: const Text('Details Product'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeData.s20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: CacheImageCustom(image: '${ConstantData.baseImage}${productModel.productImg??''}',
                height: Unit(context).getWidthSize*0.25,
                width: Unit(context).getWidthSize*0.25,),
            ),
            SizedBox(height: SizeData.s15,),
            Text(productModel.nameEn??'',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),

            Text(productModel.nameAr??'',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text(productModel.descriptionAr??'',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),

            Text(productModel.descriptionEn??'',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Text('Stock : ${productModel.stocks.toString()??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            Text('Bar-Code : ${productModel.barCode??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            SizedBox(height: SizeData.s10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text('inQty : ${productModel.inQty.toString()??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
                Expanded(
                  child: Text('outQty : ${productModel.outQty.toString()??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),

              ],
            ),

            SizedBox(height: SizeData.s10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text('Price : ${productModel.price??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
                Expanded(
                  child: Text('Discount : ${productModel.discount??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
              ],
            ),
            SizedBox(height: SizeData.s10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text('Final Price : ${productModel.finalPrice??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.primaryColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
                Expanded(
                  child: Text('Offer : ${(((productModel.discount??0)/(productModel.price??0))*100).toStringAsFixed(2)}%',style: Styles.textStyle16.copyWith(
                      color: ColorData.primaryColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
              ],
            ),
            SizedBox(height: SizeData.s10,),
            Text('Discount Start : ${productModel.discountStart??'-'}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),
            Text('Discount End : ${(productModel.discountEnd??'-')}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor.withOpacity(0.7),
                fontSize: Unit(context).getWidthSize*0.045,
                fontWeight: FontWeightStyles.semiBold
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
            )),

            SizedBox(height: SizeData.s10,),
            productModel.category!=null?
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                CacheImageCustom(image: '${ConstantData.baseImage}${productModel.category?.categoryImg??''}',
                  height: Unit(context).getWidthSize*0.25,
                  width: Unit(context).getWidthSize*0.25,),
                SizedBox(width: SizeData.s15,),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(productModel.category?.categoryNameEn??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.045,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                    SizedBox(height: SizeData.s10,),

                    Text(productModel.category?.categoryNameAr??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.045,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                  ],
                )),
              ],
            ):Container(),

            SizedBox(height: SizeData.s10,),
            productModel.subcategory!=null?Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                CacheImageCustom(image: '${ConstantData.baseImage}${productModel.subcategory?.categoryImg??''}',
                  height: Unit(context).getWidthSize*0.25,
                  width: Unit(context).getWidthSize*0.25,),
                SizedBox(width: SizeData.s15,),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(productModel.subcategory?.categoryNameEn??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.045,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                    SizedBox(height: SizeData.s10,),

                    Text(productModel.subcategory?.categoryNameAr??'',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor.withOpacity(0.7),
                        fontSize: Unit(context).getWidthSize*0.045,
                        fontWeight: FontWeightStyles.semiBold
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    )),
                  ],
                )),
              ],
            ):Container(),

            SizedBox(height: SizeData.s10,),

          ],
        ),
      ),
    );
  }
}
