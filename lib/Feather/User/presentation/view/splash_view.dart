
import 'dart:async';

import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/text_logo_custom.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart';

class SplashView extends StatefulWidget {
  const SplashView({Key? key}) : super(key: key);

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {


  @override
  void initState() {
    Timer(const Duration(seconds: 3),
            () async{
      if(SharedPreferencesServices.getDate(key: ConstantData.kLogin)??false){
        GoRouter.of(context).pushReplacement(AppRouter.kHomeView);
      }else{
        GoRouter.of(context).pushReplacement(AppRouter.kLoginView);
      }
        }
    );

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.primaryColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextLogoCustom(color: ColorData.whiteColor,
              size: Unit(context).getWidthSize*0.11),
          SizedBox(height: SizeData.s10,),
          Text('DashBoard',style:
          Styles.textStyle16.copyWith(
            color: ColorData.whiteColor,
            fontSize: Unit(context).getWidthSize*0.04
          ),)
        ],
      ),

    );
  }
}
