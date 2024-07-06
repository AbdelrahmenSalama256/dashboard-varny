
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:flutter/material.dart';

class BillCustom extends StatelessWidget {
  final int index ;
  final DetailsBillModel billModel ;
  final double totalPriceBill ;
  const BillCustom({Key? key, required this.index, required this.billModel, required this.totalPriceBill}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text('Bill Number : ${index+1}',style: Styles.textStyle16.copyWith(
            color: ColorData.primaryColor.withOpacity(0.7),
            fontSize: Unit(context).getWidthSize*0.045,
            fontWeight: FontWeightStyles.semiBold
          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        )),
        SizedBox(height: SizeData.s10,),

        Text('Vendor : ${billModel.vendorModel?.name??''}',style: Styles.textStyle16.copyWith(
            color: ColorData.blackColor.withOpacity(0.7),
            fontSize: Unit(context).getWidthSize*0.045,
            fontWeight: FontWeightStyles.semiBold
          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        )),
        SizedBox(height: SizeData.s10,),

        Text('Payment  : ${billModel.paymentMethod??''}',style: Styles.textStyle16.copyWith(
            color: ColorData.blackColor.withOpacity(0.7),
            fontSize: Unit(context).getWidthSize*0.045,
            fontWeight: FontWeightStyles.semiBold
          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        )),

        SizedBox(height: SizeData.s10,),

        Text('Create At : ${billModel.createdAt??''}',style: Styles.textStyle16.copyWith(
            color: ColorData.blackColor.withOpacity(0.7),
            fontSize: Unit(context).getWidthSize*0.045,
            fontWeight: FontWeightStyles.semiBold
          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        )),

        SizedBox(height: SizeData.s10,),

        Text('Total Price : ${totalPriceBill.toStringAsFixed(2)}',style: Styles.textStyle16.copyWith(
            color: ColorData.blackColor.withOpacity(0.7),
            fontSize: Unit(context).getWidthSize*0.045,
            fontWeight: FontWeightStyles.semiBold
          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        )),
        SizedBox(height: SizeData.s10,),
      ],
    );
  }
}
