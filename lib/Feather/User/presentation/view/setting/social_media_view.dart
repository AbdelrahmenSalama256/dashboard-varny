
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/helper/sussess_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/User/date/model/social_media_model.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaView extends StatefulWidget {
  const SocialMediaView({Key? key,}) : super(key: key);

  @override
  State<SocialMediaView> createState() => _SocialMediaViewState();
}

class _SocialMediaViewState extends State<SocialMediaView> {

  @override
  void initState() {
      BlocProvider.of<UserCubit>(context).getSocialMedia();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit,UserState>(
        builder: (context,state){
          var cubit = UserCubit.get(context);
          return Scaffold(
              backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title:const Text('Social Media'),
                actions: [
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kAddSocialMediaView,
                            extra: {
                              'SocialMediaModel':SocialMediaModel(),
                              'IsEdit':false,
                            });
                      },
                      child: const Icon(Icons.add)),
                  SizedBox(width: SizeData.s20,)
                ],
              ),
              body:  Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.socialMediaModel.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LoadingGetSocialMediaState|| state is LoadingDeleteSocialMediaState )?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.socialMediaModel.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: InkWell(
                              onTap: (){
                                GoRouter.of(context).push(AppRouter.kAddSocialMediaView,
                                    extra: {
                                      'SocialMediaModel':cubit.socialMediaModel[index],
                                      'IsEdit':true,
                                    });
                              },
                              child: Column(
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
                                                Text('Platform : ${cubit.socialMediaModel[index].platform??''}',style: Styles.textStyle16.copyWith(
                                                    color: ColorData.blackColor.withOpacity(0.7),
                                                    fontSize: Unit(context).getWidthSize*0.045,
                                                    fontWeight: FontWeightStyles.semiBold
                                                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                                )),
                                                SizedBox(height: SizeData.s10,),
                                              ],
                                            )),
                                            SizedBox(width: SizeData.s20,),
                                            InkWell(
                                              onTap: (){
                                                showDialog(context: context,
                                                    barrierDismissible: false,
                                                    builder: (context){
                                                      return Dialogs.showDefaultDialog(
                                                          title: 'Delete This Social',
                                                          context: context,
                                                          subTitle: 'You Sure Delete This Social',
                                                          fun: (){
                                                            cubit.deleteSocialMedia(id: cubit.socialMediaModel[index].id.toString());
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

                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: MainButtonCustom(text: 'Go',fct: ()async{
                                                try{
                                                  await launch(cubit.socialMediaModel[index].link??'');
                                                }catch(e){
                                                  debugPrint(e.toString());
                                                }
                                              },),
                                            ),
                                            SizedBox(width: SizeData.s15,),
                                            Expanded(
                                              flex: 2,
                                              child: MainButtonCustom(text: 'Copy Link',
                                              fct: (){
                                                Clipboard.setData(ClipboardData(text: cubit.socialMediaModel[index].link??''));
                                                showSuccessToast(context: context,msg: 'Copied Success');

                                              },),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10,),
                                      ],
                                    ),
                                  ),

                                  Divider(color: ColorData.blackColor,indent: 2),
                                ],
                              ),
                            ),
                          );
                        }),
                  ),
                ],
              )
          );
        },
        listener: (context,state){

        });
  }
}
