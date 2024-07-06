
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class TotalCustom extends StatelessWidget {
  final int total;
  const TotalCustom({Key? key, required this.total}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Total : ',style: Styles.textStyle70.copyWith(
              color: ColorData.primaryColor,
              fontWeight: FontWeightStyles.bold,
              fontSize: Unit(context).getWidthSize*0.05
          )),

          Text('$total',style: Styles.textStyle70.copyWith(
              color: ColorData.primaryColor,
              fontWeight: FontWeightStyles.semiBold,
              fontSize: Unit(context).getWidthSize*0.05
          )),
        ],
      ),
    );
  }
}
