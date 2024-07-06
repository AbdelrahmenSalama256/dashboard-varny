
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:flutter/material.dart';

class DropdownCustom extends StatelessWidget {
  final void Function(Object?)? onChanged;
  final Object? value;
  Color ? color;
  final List<DropdownMenuItem<Object>>? items;
   DropdownCustom({Key? key, this.onChanged, this.value, this.items , this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
        items: items,
        value: value,
        onChanged: onChanged,
      isDense: true,
      isExpanded: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: color,
        contentPadding: const EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:BorderSide(color:ColorData.purpleColor),
        ),
        enabledBorder: OutlineInputBorder(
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
      validator: (val){
          if(val ==null){
            return 'Please Select Here';
          }
      },
    );
  }
}
