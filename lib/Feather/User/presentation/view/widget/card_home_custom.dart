
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CardHomeCustom extends StatelessWidget {
  final String title ;
  final Function() fct ;
  IconData? icons ;
  String? image;
  final Color color;
  bool ? isShowDriver;
  CardHomeCustom({Key? key, required this.title,this.image,this.icons, required this.fct, required this.color,this.isShowDriver}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: fct,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding:  const EdgeInsets.symmetric(horizontal: 5,),
            margin:  EdgeInsets.symmetric(vertical: 5,horizontal: SizeData.s10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(SizeData.s6),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(SizeData.s10),
                  ),
                  child: image==null?Icon(icons,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.048):
                  SvgPicture.asset(image!,color: ColorData.whiteColor,height: Unit(context).getWidthSize*0.048 ,width: Unit(context).getWidthSize*0.048,),
                ),

                const SizedBox(width: 10,),
                Expanded(
                  child: Text(title,style: Styles.textStyle16.copyWith(
                    color: ColorData.blackColor.withOpacity(0.7),
                    fontSize: Unit(context).getWidthSize*0.04,
                    fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ),
                Icon(Icons.arrow_forward_ios_outlined,color: ColorData.gray2Color,size: Unit(context).getWidthSize*0.045),
              ],
            ),
          ),
          (isShowDriver??false) ? Container():Divider(color: ColorData.gray2Color,),
        ],
      ),
    );
  }
}
