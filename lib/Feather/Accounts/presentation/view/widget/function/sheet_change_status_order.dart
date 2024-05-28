
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:group_button/group_button.dart';

buildChangeStatusOrderSheet({required BuildContext context ,required String idOrder ,required String orderStatus}){

  GroupButtonController controllerGroup = GroupButtonController();
  List<String> statusList=['received','preparing','ontheway','delivered','cancelled'];
  String status=orderStatus;

  return showModalBottomSheet(
    context: context,
    backgroundColor: ColorData.whiteColor,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Change Status Order',style: Styles.textStyle16.copyWith(
                  color: ColorData.blackColor.withOpacity(0.7),
                  fontSize: Unit(context).getWidthSize*0.05,
                  fontWeight: FontWeightStyles.semiBold
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s20,),

              GroupButton(
                controller: controllerGroup,
                isRadio: true,
                enableDeselect: false,
                buttonIndexedBuilder: (select ,index ,context ){
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(SizeData.s10),
                      border: Border.all(
                        color: ColorData.gray4Color
                      )
                    ),
                    child: Row(
                      children: [
                        Icon(select?Icons.radio_button_on:Icons.circle_outlined,color: ColorData.primaryColor),
                        SizedBox(width: SizeData.s10,),
                        Text(statusList[index],style: Styles.textStyle16.copyWith(
                            color: ColorData.blackColor.withOpacity(0.7),
                            fontSize: Unit(context).getWidthSize*0.05,
                            fontWeight: FontWeightStyles.medium
                          //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                        )),
                      ],
                    ),
                  );
                },
                onSelected: (_,index,select){
                  status=statusList[index];
                },
                buttons: [...statusList],
              ),

              SizedBox(height: SizeData.s20,),

              BlocConsumer<AccountsCubit,AccountsState>(
                  builder: (context,state){
                    var cubit = AccountsCubit.get(context);
                    return (state is LeadingChangeStatusOrdersState)?LoadingAppCustom():
                      MainButtonCustom(text: 'Change Status',
                        fct: (){
                        cubit.changeStatusOrders(idOrder: idOrder,status: status);
                        },);
                  },
                  listener: (context,state){
                    if(state is SuccessChangeStatusOrderState){
                      Navigator.pop(context);
                    }else if(state is ErrorChangeStatusOrderState){
                      showErrorToast(context: context,msg: 'Error ');
                    }
                  }),
              SizedBox(height: SizeData.s20,),
            ],
          ),
        );
      });
    },
  );
}