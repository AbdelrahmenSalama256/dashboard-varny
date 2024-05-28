

import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class Dialogs{
  static showDefaultDialog({required String title , required BuildContext context , required String subTitle , required Function() fun}){
    return AlertDialog(
      backgroundColor: ColorData.whiteColor,
      title: Text(title,style: Styles.textStyle16.copyWith(
          fontSize: Unit(context).getWidthSize*0.06,
          fontWeight: FontWeightStyles.bold,
          color: ColorData.blackColor
      )),
      elevation: 0.0,
      content:
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Text(subTitle,style: Styles.textStyle16.copyWith(
                fontSize: Unit(context).getWidthSize*0.035,
                color: ColorData.blackColor
            )),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancel',style: Styles.textStyle16.copyWith(
            fontSize: Unit(context).getWidthSize*0.04,
            color: ColorData.blackColor
        )),),
        TextButton(onPressed:fun , child: Text('Ok',style: Styles.textStyle16.copyWith(
            fontSize: Unit(context).getWidthSize*0.04,
            color: ColorData.primaryColor
        )),)
      ],
    );
  }
}