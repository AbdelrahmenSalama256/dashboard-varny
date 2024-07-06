
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class TotalAmountSumCustom extends StatelessWidget {
  final double sumTotal;
  const TotalAmountSumCustom({Key? key, required this.sumTotal}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Total Amount : ',style: Styles.textStyle70.copyWith(
              color: ColorData.primaryColor,
              fontWeight: FontWeightStyles.bold,
              fontSize: Unit(context).getWidthSize*0.037
          )),

          Expanded(
            child: Text('$sumTotal',style: Styles.textStyle70.copyWith(
                color: ColorData.primaryColor,
                fontWeight: FontWeightStyles.semiBold,
                fontSize: Unit(context).getWidthSize*0.037
            )),
          ),
        ],
      ),
    );
  }
}
