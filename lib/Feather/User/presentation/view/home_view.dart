
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'widget/card_home_custom.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit,UserState>(
        builder: (context,state){
          var cubit = UserCubit.get(context);
          return Scaffold(
            appBar: AppBar(
              title: Text('VARNY',
              style: TextStyle(
                fontWeight: FontWeightStyles.black,
                fontSize: Unit(context).getWidthSize*0.06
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
                         title: 'Banner',
                         fct: (){
                           GoRouter.of(context).push(AppRouter.kBannerView);
                         },
                         icons: Icons.image,
                         color: ColorData.greenColor,
                       ),
                       CardHomeCustom(
                         title: 'Brand',
                         fct: (){
                           GoRouter.of(context).push(AppRouter.kBrandView);
                         },
                         icons: Icons.ac_unit,
                         color: ColorData.purpleColor,
                       ),

                       CardHomeCustom(
                         title: 'Category',
                         fct: (){
                           GoRouter.of(context).push(AppRouter.kMainCategoryView);
                         },
                         icons: Icons.category,
                         color: ColorData.blueColor,
                       ),

                       CardHomeCustom(
                         title: 'Product',
                         fct: (){
                           GoRouter.of(context).push(AppRouter.kMainProductView);
                         },
                         icons: Icons.shopping_basket,
                         color: ColorData.primaryColor,
                         isShowDriver: true,
                       ),

                     ],
                   ),
                 ),


                  SizedBox(height: SizeData.s25,),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: SizeData.s5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(SizeData.s10),
                      color: ColorData.whiteColor,
                    ),
                    child: Column(
                      children: [
                        CardHomeCustom(
                          title: 'Orders',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kOrderView);
                          },
                          icons: Icons.category,
                          color: ColorData.blueColor,
                        ),

                        CardHomeCustom(
                          title: 'Purchases',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kPurchasesView);
                          },
                          icons: Icons.cast_for_education,
                          color: ColorData.greenColor,
                        ),
                        CardHomeCustom(
                          title: 'Reports',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kReportsView);
                          },
                          icons: Icons.repeat,
                          color: ColorData.blackColor,
                          isShowDriver: true,
                        ),

                      ],
                    ),
                  ),


                  SizedBox(height: SizeData.s25,),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: SizeData.s5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(SizeData.s10),
                      color: ColorData.whiteColor,
                    ),
                    child: Column(
                      children: [
                        CardHomeCustom(
                          title: 'Notifications',
                          fct: (){
                          },
                          icons: Icons.notifications_none,
                          color: ColorData.primaryColor,
                        ),

                        CardHomeCustom(
                          title: 'Reviews',
                          fct: (){
                          },
                          icons: Icons.star,
                          color: ColorData.greenColor,
                        ),

                        CardHomeCustom(
                          title: 'Working Hours',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kOpenCloseTimeView);
                          },
                          icons: Icons.lock_clock,
                          color: ColorData.blueColor,
                        ),

                        CardHomeCustom(
                          title: 'Setting',
                          fct: (){
                            GoRouter.of(context).push(AppRouter.kSettingView);
                          },
                          icons: Icons.settings,
                          color: ColorData.greenColor,
                          isShowDriver: true,
                        ),

                      ],
                    ),
                  ),





                  SizedBox(height: SizeData.s35+10,),
                  const SizedBox(height: 40,),
                  (state is LoadingLogoutState)?
                  const LoadingAppCustom():
                  Center(
                    child: MainButtonCustom(text: 'Logout',
                      fct: (){
                        showDialog(context: context,
                            barrierDismissible: false,
                            builder: (context){
                              return Dialogs.showDefaultDialog(title: 'Logout',
                                  context: context,
                                  subTitle: 'You Sure Logout',
                                  fun: (){
                                    cubit.logout();
                                    Navigator.pop(context);
                                  });
                            });
                      },),
                  )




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
