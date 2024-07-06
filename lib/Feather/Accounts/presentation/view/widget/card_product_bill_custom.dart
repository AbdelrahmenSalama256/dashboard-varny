
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class CardProductBillCustom extends StatelessWidget {
  final String image ;
  final String nameEn ;
  final String nameAr ;
  int? inQty ;
  double? unitCost ;
  CardProductBillCustom({Key? key, required this.image,this.inQty, this.unitCost, required this.nameEn, required this.nameAr,}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CacheImageCustom(image: '${ConstantData.baseImage}$image',
                height: Unit(context).getWidthSize*0.25,
                width: Unit(context).getWidthSize*0.25,),
              SizedBox(width: SizeData.s15,),
              Expanded(child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nameEn,style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.04,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),

                  Text(nameAr,style: Styles.textStyle16.copyWith(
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
          

          (unitCost!=null && inQty!=null)?
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Qty : $inQty',style: Styles.textStyle16.copyWith(
                  color: ColorData.blackColor,
                  fontSize: Unit(context).getWidthSize*0.035,
                  fontWeight: FontWeightStyles.semiBold
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),
              
              Text('Cost Price : $unitCost',style: Styles.textStyle16.copyWith(
                  color: ColorData.blackColor,
                  fontSize: Unit(context).getWidthSize*0.035,
                  fontWeight: FontWeightStyles.semiBold
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),

              Text('Amount : ${((inQty??0) * (unitCost??0)).toStringAsFixed(2)}',style: Styles.textStyle16.copyWith(
                  color: ColorData.primaryColor,
                  fontSize: Unit(context).getWidthSize*0.035,
                  fontWeight: FontWeightStyles.semiBold
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),
              
              
            ],
          ):Container(),

        ],
      ),
    );
  }
}
