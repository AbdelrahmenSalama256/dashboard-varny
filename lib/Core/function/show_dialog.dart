

import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class Dialogs{
  static showDefaultDialog({required String title , required BuildContext context , required String subTitle , required Function() fun}){
    return AlertDialog(
      backgroundColor: ColorData.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15)
      ),
      elevation: 0.0,
      contentPadding: EdgeInsets.zero,
      insetPadding: EdgeInsets.all(SizeData.s20),
      content:
      Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: SizeData.s15,),
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(title,style: Styles.textStyle16.copyWith(
                fontSize: Unit(context).getWidthSize*0.06,
                fontWeight: FontWeightStyles.bold,
                color: ColorData.blackColor
            )),
          ),
          SizedBox(height: SizeData.s20,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Text(subTitle,style: Styles.textStyle16.copyWith(
                fontSize: Unit(context).getWidthSize*0.035,
                color: ColorData.blackColor
            ),textAlign: TextAlign.center),
          ),
          SizedBox(height: SizeData.s20,),
          Divider(color: ColorData.gray4Color,thickness: 1.5,height: 0),
          Row(
            children: [
              Expanded(
                child: TextButton(onPressed: (){
                  Navigator.pop(context);
                }, child: Text('Cancel',style: Styles.textStyle16.copyWith(
                  fontSize: Unit(context).getWidthSize*0.035,
                  color: ColorData.blackColor,
                  fontWeight: FontWeightStyles.semiBold,
                )),),
              ),
              SizedBox(
                height: 50,
                child: VerticalDivider(color: ColorData.gray4Color,thickness: 1.5),
              ),
              Expanded(
                child: TextButton(onPressed:fun , child: Text('Ok',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.035,
                    fontWeight: FontWeightStyles.semiBold,
                    color: ColorData.primaryColor
                )),),
              )
            ],
          ),
        ],
      ),
    );
  }
}