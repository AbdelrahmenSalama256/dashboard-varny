
import 'package:flutter/material.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';


class MainButtonCustom extends StatelessWidget {
  final String text;
  Function()? fct;
  Color ? color;
  MainButtonCustom({Key? key, required this.text, this.fct ,this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
        onPressed: fct,
        padding: EdgeInsets.symmetric(vertical: SizeData.s10,),
        color: color??ColorData.primaryColor,
        minWidth: double.infinity,
        height: 50,
        elevation: 0.0,
        disabledColor:ColorData.primaryColor.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(text,
          style: Styles.textStyle16.copyWith(
            fontSize: Unit(context).getWidthSize*0.042,
            height: 0.0,
              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily,
            color: color==null ? ColorData.whiteColor: ColorData.primaryColor
          ), textAlign: TextAlign.center,)
    );
  }
}
