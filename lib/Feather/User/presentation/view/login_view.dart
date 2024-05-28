
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/text_logo_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginView extends StatelessWidget {

  LoginView({Key? key,}) : super(key: key);

  final TextEditingController emailController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  FocusNode emailFocus=FocusNode();
  FocusNode passwordFocus=FocusNode();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        backgroundColor: ColorData.primaryColor,
        elevation: 0.0,
        foregroundColor: ColorData.whiteColor,
      ),
      body: BlocConsumer<UserCubit,UserState>(
        builder: (context,state){
          var cubit=UserCubit.get(context);
          return Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: ColorData.primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(SizeData.s20),
                      bottomRight: Radius.circular(SizeData.s20),
                    )
                ),
                child: TextLogoCustom(color: ColorData.whiteColor),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(SizeData.s20),
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: kForm,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: SizeData.s10,),
                        Text('Welcome Again',style: Styles.textStyle70.copyWith(
                            fontSize: Unit(context).getWidthSize*0.058,
                            color: ColorData.primaryColor,
                            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily

                        ),),
                        SizedBox(height: SizeData.s10,),
                        Text('Please login to your account to continue using the application',style: Styles.textStyle16.copyWith(
                            fontSize: Unit(context).getWidthSize*0.042,
                            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily,
                            color: ColorData.blackColor
                        ),),
                        SizedBox(height: SizeData.s20,),
                        Text('Email',style: Styles.textStyle16.copyWith(
                            fontSize: Unit(context).getWidthSize*0.032,
                            color: ColorData.blackColor,
                            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                        ),),
                        SizedBox(height: SizeData.s10,),
                        InputTextCustom(
                          controller: emailController,
                          focusNode: emailFocus,
                          onEditingComplete: ()=>FocusScope.of(context).requestFocus(passwordFocus),
                          inputType: TextInputType.emailAddress,
                          labelText: 'Email',
                        ),
                        SizedBox(height: SizeData.s15,),
                        Text('Password',style: Styles.textStyle16.copyWith(
                            fontSize: Unit(context).getWidthSize*0.032,
                            color: ColorData.blackColor,
                            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                        ),),
                        SizedBox(height: SizeData.s10,),
                        InputTextCustom(
                          controller: passwordController,
                          focusNode: passwordFocus,
                          inputType: TextInputType.text,
                          labelText: 'Password',
                          obscureText: cubit.obscureText,
                          suffixIcon: Icon(cubit.obscureText?Icons.visibility_off:Icons.visibility,color: ColorData.primaryColor),
                          onTapSuffix: cubit.changeShowPassword,
                        ),
                        SizedBox(height: SizeData.s20,),
                        (state is LoadingLoginState)?
                        const LoadingAppCustom():
                        MainButtonCustom(text: 'Sign In',fct: (){
                          if(kForm.currentState!.validate()){
                            cubit.login(
                                email: emailController.text,
                                password: passwordController.text);
                          }
                        }),
                        SizedBox(height: SizeData.s15,),

                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        listener: (context,state){
          if(state is SuccessLoginState){
            context.go(AppRouter.kHomeView);
          }else if(state is ErrorLoginState){
            showErrorToast(context: context,msg: 'Registration Not Completed');
          }else if(state is FailedLoginState){
            showErrorToast(context: context,msg: state.msg??'');
          }

        },
      ),
    );
  }
}
