
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/User/date/model/policy_model.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';

class CardTermCustom extends StatelessWidget {
  final PolicyModel policyModel;
  final bool isTerm;
  const CardTermCustom({Key? key, required this.policyModel, required this.isTerm}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Title En : ${policyModel.title??''}',style: Styles.textStyle16.copyWith(
                          color: ColorData.blackColor.withOpacity(0.7),
                          fontSize: Unit(context).getWidthSize*0.045,
                          fontWeight: FontWeightStyles.semiBold
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      )),
                      SizedBox(height: SizeData.s10,),

                      Text('Title Ar : ${policyModel.titleAr??''}',style: Styles.textStyle16.copyWith(
                          color: ColorData.blackColor.withOpacity(0.7),
                          fontSize: Unit(context).getWidthSize*0.045,
                          fontWeight: FontWeightStyles.semiBold
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      )),
                    ],
                  )),
                  SizedBox(width: SizeData.s20,),
                  InkWell(
                    onTap: (){
                      showDialog(context: context,
                          barrierDismissible: false,
                          builder: (context){
                            return Dialogs.showDefaultDialog(
                                title: (isTerm)?'Delete This Term':'Delete This About Website',
                                context: context,
                                subTitle: (isTerm)?'You Sure Delete This Term':'You Sure Delete This About Website',
                                fun: (){
                                  if(isTerm){
                                    BlocProvider.of<UserCubit>(context).deleteTermConditions(id: policyModel.id.toString());
                                  }else{
                                    BlocProvider.of<UserCubit>(context).deleteAboutWebsite(id: policyModel.id.toString());
                                  }
                                  Navigator.pop(context);
                                });
                          });
                    },
                    child: Icon(IconlyLight.delete,
                      color: ColorData.primaryColor,
                      size: Unit(context).getWidthSize*0.1,),
                  )
                ],
              ),
              SizedBox(height: SizeData.s10,),
              Text('Content Ar : ${policyModel.contentAr??''}',style: Styles.textStyle16.copyWith(
                color: ColorData.blackColor,
                fontSize: Unit(context).getWidthSize*0.04,
                fontWeight: FontWeightStyles.medium,
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),
              Text('Content En : ${policyModel.content??''}',style: Styles.textStyle16.copyWith(
                  color: ColorData.blackColor,
                  fontSize: Unit(context).getWidthSize*0.04,
                  fontWeight: FontWeightStyles.medium
                //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
              )),
              SizedBox(height: SizeData.s10,),
            ],
          ),
        ),

        Divider(color: ColorData.blackColor,indent: 2),
      ],
    );
  }
}
