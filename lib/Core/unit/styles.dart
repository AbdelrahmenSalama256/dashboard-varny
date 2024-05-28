
import 'package:flutter/material.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';

abstract class Styles {
  static const fontFamily='Poppins';
  static const fontFamily2='IBMPlexSansArabic';

  static TextStyle textStyle70 = TextStyle(
    color: ColorData.whiteColor,
    fontWeight: FontWeightStyles.black,
    fontSize: 70,
    height: 0.0,
    fontFamily: fontFamily,
  );

  static TextStyle textStyle16 = TextStyle(
    color: ColorData.whiteColor,
    fontWeight: FontWeightStyles.regular,
    fontSize: 16,
    height: 0.0,
    fontFamily: fontFamily,
  );



}