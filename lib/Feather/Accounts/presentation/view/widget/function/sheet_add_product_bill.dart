
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

buildAddProductBillSheet({required BuildContext context , required bool isAdd ,required int id , required String nameAr,required String nameEn,required String image,int? inQty, double?unitCost }){

  final TextEditingController unitCostController=TextEditingController();
  final TextEditingController inQtyController=TextEditingController();
  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  if(!isAdd){
    unitCostController.text= unitCost.toString();
    inQtyController.text= inQty.toString();
  }

  return showModalBottomSheet(
    context: context,
    backgroundColor: ColorData.whiteColor,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius:  BorderRadius.only(
        topLeft: Radius.circular(SizeData.s20),
        topRight: Radius.circular(SizeData.s20),
      ),
    ),
    builder: (BuildContext cnx ,) {
      return StatefulBuilder(builder: (context, setState1){
        return SingleChildScrollView(
          padding: EdgeInsets.only(
              top: SizeData.s20,
              left: SizeData.s20,
              right: SizeData.s20,
              bottom: MediaQuery.of(context).viewInsets.bottom,),
          child: Form(
            key: kForm,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${isAdd?'Add':'Edit'} Product',style: Styles.textStyle16.copyWith(
                        color: ColorData.blackColor,
                        fontWeight: FontWeightStyles.semiBold,
                        fontSize: Unit(context).getWidthSize*0.045,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    ),),
                    CloseButton(
                      onPressed: (){
                        Navigator.pop(context);
                      },
                    )
                  ],
                ),
                SizedBox(height: SizeData.s10,),
                Text('Qty',style: Styles.textStyle16.copyWith(
                  fontSize: Unit(context).getWidthSize*0.032,
                  color: ColorData.blackColor,
                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                ),),
                SizedBox(height: SizeData.s10,),
                InputTextCustom(
                  controller: inQtyController,
                  inputType: TextInputType.number,
                  labelText:'Qty',
                ),
                SizedBox(height: SizeData.s20,),

                Text('Cost Price',style: Styles.textStyle16.copyWith(
                  fontSize: Unit(context).getWidthSize*0.032,
                  color: ColorData.blackColor,
                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                ),),
                SizedBox(height: SizeData.s10,),

                InputTextCustom(
                  controller: unitCostController,
                  inputType: TextInputType.number,
                  labelText:'Unit Price',
                ),
                SizedBox(height: SizeData.s20,),

                BlocConsumer<AccountsCubit,AccountsState>(
                    builder: (context,state){
                      var cubit = AccountsCubit.get(context);
                      return
                      MainButtonCustom(text: isAdd?'Add':'Edit',
                        fct: (){
                        if(kForm.currentState!.validate()){
                          if(isAdd){
                            cubit.addBillProduct(
                                id: id,
                                nameAr: nameAr,
                                nameEn: nameEn,
                                image: image,
                                inQty: int.parse(inQtyController.text),
                                unitCost: double.parse(unitCostController.text));
                          }else{
                            cubit.editItemBillProduct(
                                id: id,
                                nameAr: nameAr,
                                nameEn: nameEn,
                                image: image,
                                inQty: int.parse(inQtyController.text),
                                unitCost: double.parse(unitCostController.text));
                          }
                        }
                        Navigator.of(context).pop();

                      },);
                    },
                    listener: (context,state){
                    }),
                SizedBox(height: SizeData.s20,),
              ],
            ),
          ),
        );
      });
    },
  );
}