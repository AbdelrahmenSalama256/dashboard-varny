
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class TextLogoCustom extends StatelessWidget {
  final Color color;
  double? size;
  TextLogoCustom({Key? key, required this.color,this.size}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('VARNY',style: Styles.textStyle70.copyWith(
          fontSize: size?? Unit(context).getWidthSize*0.18,
        color: color
      )),
    );
  }
}
