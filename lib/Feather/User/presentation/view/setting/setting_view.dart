
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_home_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SettingView extends StatelessWidget {
  const SettingView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit,UserState>(
        builder: (context,state){
          var cubit = UserCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text('Setting',
                  style: TextStyle(
                      fontWeight: FontWeightStyles.black,
                      fontSize: Unit(context).getWidthSize*0.08
                  )),
              centerTitle: true,

            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.all(SizeData.s20),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [


                  Container(
                    padding: EdgeInsets.symmetric(vertical: SizeData.s5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(SizeData.s10),
                      color: ColorData.whiteColor,
                    ),
                    child: Column(
                      children: [
                        CardHomeCustom(
                          title: 'Term and Conditions',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kTermAndConditionsView,extra: true);
                          },
                          icons: Icons.trending_down,
                          color: ColorData.greenColor,
                        ),
                        CardHomeCustom(
                          title: 'About Website',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kTermAndConditionsView,extra: false);
                          },
                          icons: Icons.web,
                          color: ColorData.blackColor,
                        ),

                        CardHomeCustom(
                          title: 'Social Media',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kSocialMediaView);
                          },
                          icons: Icons.score_sharp,
                          isShowDriver: true,
                          color: ColorData.blueColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessLogoutState || state is ErrorLogoutState){
            context.go(AppRouter.kLoginView);
          }
        });
  }
}
