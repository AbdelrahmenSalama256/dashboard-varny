
import 'dart:core';
import 'package:flutter/material.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';

class InputTextCustom extends StatelessWidget {
  final TextEditingController controller;
  final TextInputType inputType;
  String ? labelText;
  Widget ? suffixIcon;
  String? suffixText;
  double? suffixSizeText;
  IconData? prefixIcon;
  Function()? onTapSuffix;
  Function()? onEditingComplete;
  bool? obscureText;
  FocusNode? focusNode;
  int? mixLine;
  FormFieldValidator<String>? validator;
  Function(String)? onChanged;
  TextInputAction? textInputAction;
  Function()? onTap;
  bool? enabled;
  InputTextCustom({Key? key, required this.controller, required this.inputType,this.onTap,this.enabled,this.focusNode,this.labelText,
  this.mixLine,this.obscureText,this.onChanged,this.onEditingComplete,this.onTapSuffix,this.prefixIcon,
  this.suffixIcon,this.suffixSizeText,this.suffixText,this.textInputAction,this.validator}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onEditingComplete: onEditingComplete,
      onTap: onTap,
      focusNode: focusNode,
      textInputAction: textInputAction??TextInputAction.next,
      keyboardType:inputType ,
      controller: controller,
      enabled: enabled,
      textAlign: TextAlign.start,
      maxLines: mixLine??1,
      obscureText: obscureText??false,
      style: const TextStyle(
          color: Color(0XFF090A0A),
          fontWeight: FontWeight.w400,
          fontSize: 16
      ),
      decoration: InputDecoration(
        hintText: labelText,
        hintStyle: Styles.textStyle16.copyWith(
          fontSize: Unit(context).getWidthSize*0.034,
          color: ColorData.purpleColor,
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        ),
        errorStyle: Styles.textStyle16.copyWith(
            fontSize: Unit(context).getWidthSize*0.034,
            color: ColorData.primaryColor,
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
        ),
        prefixIcon:prefixIcon!=null?Icon(prefixIcon,color:ColorData.primaryColor,):null ,
        suffixText:suffixText ,
        suffixStyle: TextStyle(fontSize:suffixSizeText??0,color: ColorData.blackColor,
            fontWeight: FontWeightStyles.light),
        suffixIcon: suffixIcon!=null?
        IconButton(
            onPressed: onTapSuffix,
            icon: suffixIcon!):null,
        contentPadding:const  EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:BorderSide(color:ColorData.purpleColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:BorderSide(color:ColorData.purpleColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:BorderSide(color:ColorData.purpleColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:const BorderSide(color:Colors.red),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color:ColorData.primaryColor),
        ),
      ),
      validator: validator??(String? val){
        if(val!.isEmpty){
          return 'Field Required';
        }
      },
      onChanged: onChanged,
    );
  }
}
