
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:flutter/material.dart';

class InputSearchCustom extends StatelessWidget {
  final Function() fct;
  final TextEditingController searchController;
  final FocusNode focusNode;
  void Function(String)? onChanged;
  InputSearchCustom({Key? key, required this.fct, required this.searchController, required this.focusNode , required this.onChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      onEditingComplete: fct,
      onTap: (){
        if(searchController.selection == TextSelection.fromPosition(TextPosition(offset: searchController.text.length -1))){
          searchController.selection = TextSelection.fromPosition(TextPosition(offset: searchController.text.length));
        }
      },
      textInputAction:TextInputAction.next,
      keyboardType:TextInputType.text ,
      controller: searchController,
      textAlign: TextAlign.start,
      focusNode: focusNode,
      style:  TextStyle(
        color: const Color(0XFF090A0A),
        fontWeight: FontWeight.w400,
        fontSize: Unit(context).getWidthSize*0.035,
      ),
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle: Styles.textStyle16.copyWith(
          fontSize: Unit(context).getWidthSize*0.035,
          color: ColorData.blackColor,
          // fontFamily: context.locale == const Locale('ar')? Styles.fontFamily2:Styles.fontFamily
        ),
        filled: true,
        fillColor: ColorData.whiteColor,
        suffixIcon:
        IconButton(onPressed: fct,
            icon:  Icon(Icons.search,color: ColorData.primaryColor,)),
        contentPadding:const  EdgeInsets.all(5),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide:BorderSide(color:ColorData.whiteColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide:BorderSide(color:ColorData.whiteColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide:const BorderSide(color:Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color:ColorData.whiteColor),
        ),
      ),
    );
  }
}
