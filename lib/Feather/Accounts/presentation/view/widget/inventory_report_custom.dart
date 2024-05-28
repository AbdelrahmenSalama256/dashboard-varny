
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/inventory_model.dart';
import 'package:flutter/material.dart';

class InventoryReportCustom extends StatelessWidget {
  final InventoryModel inventoryModel;
  final int index;
  const InventoryReportCustom({Key? key, required this.inventoryModel, required this.index}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
         /* Text('Name Arabic: ${inventoryModel.nameAr??''}',style: Styles.textStyle16.copyWith(
              color: ColorData.blackColor.withOpacity(0.7),
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),*/
          SizedBox(height: SizeData.s10,),
          Text('$index - Item: ${inventoryModel.nameEn??''}',style: Styles.textStyle16.copyWith(
              color: ColorData.blackColor.withOpacity(0.7),
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),
          SizedBox(height: SizeData.s10,),

          ((inventoryModel.barCode??'')!='')?Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('BorCode : ${inventoryModel.barCode??''}',style: Styles.textStyle16.copyWith(
                  color: ColorData.blackColor.withOpacity(0.7),
                  fontSize: Unit(context).getWidthSize*0.045,
                  fontWeight: FontWeightStyles.semiBold
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),
            ],
          ):Container(),

          ((inventoryModel.inQty??'')!='')?Column(
           mainAxisSize: MainAxisSize.min,
           mainAxisAlignment: MainAxisAlignment.start,
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text('In Qty : ${inventoryModel.inQty??''}',style: Styles.textStyle16.copyWith(
                 color: ColorData.blackColor.withOpacity(0.7),
                 fontSize: Unit(context).getWidthSize*0.045,
                 fontWeight: FontWeightStyles.semiBold
               //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
             )),
             SizedBox(height: SizeData.s10,),
           ],
         ):Container(),

          Text('Out Qty : ${inventoryModel.outQty??''}',style: Styles.textStyle16.copyWith(
              color: ColorData.blackColor.withOpacity(0.7),
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),
          SizedBox(height: SizeData.s10,),
          Text('Stock : ${inventoryModel.stocks??''}',style: Styles.textStyle16.copyWith(
              color: ColorData.primaryColor,
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),
          SizedBox(height: SizeData.s10,),

          ((inventoryModel.totalAmount??'')!='')?
          Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Amounts : ${inventoryModel.totalAmount??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.primaryColor,
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                ],
              ):Container(),

          ((inventoryModel.totalPriceOfOutQuantity??'')!='')?
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Total Price Of Out : ${inventoryModel.totalPriceOfOutQuantity??''}',style: Styles.textStyle16.copyWith(
                  color: ColorData.primaryColor,
                  fontSize: Unit(context).getWidthSize*0.045,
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
