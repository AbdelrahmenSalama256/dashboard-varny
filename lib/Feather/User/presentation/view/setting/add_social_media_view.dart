

import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/User/date/model/social_media_model.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddSocialMediaView extends StatefulWidget {
  final SocialMediaModel socialMediaModel;
  final bool isEdit;
  const AddSocialMediaView({Key? key, required this.socialMediaModel, required this.isEdit,}) : super(key: key);

  @override
  State<AddSocialMediaView> createState() => _AddSocialMediaViewState();
}

class _AddSocialMediaViewState extends State<AddSocialMediaView> {

  GlobalKey<FormState> kForm=GlobalKey<FormState>();
  final TextEditingController lineController=TextEditingController();
  String ?name;
  List<String> listName=['Facebook','Twitter','Instagram','YouTube','Snapchat','TikTok','WhatsApp','Phone'];

  @override
  void initState() {
    if(widget.isEdit){
      lineController.text = widget.socialMediaModel.link??'';
      name = widget.socialMediaModel.platform??'';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text((widget.isEdit ?'Update Social Media' :'Add Social Media')),
      ),
      body: BlocConsumer<UserCubit,UserState>(
        builder: (context,state){
          var cubit=UserCubit.get(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(SizeData.s20),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: kForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: SizeData.s20,),

                  Text('Link',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: lineController,
                    inputType: TextInputType.text,
                    labelText:'Link',
                  ),
                  SizedBox(height: SizeData.s15,),

                  Text('Name',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  DropdownCustom(
                      value: name,
                      items: [
                        ...listName.map((e){
                          return DropdownMenuItem(
                              value: e,
                              child: Text(e)
                          );}),
                      ],
                      onChanged: (val){
                        name= val.toString();
                        setState(() {});
                      }

                  ),



                  SizedBox(height: SizeData.s20,),
                  (state is LoadingAddSocialMediaState || state is LoadingEditSocialMediaState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text:widget.isEdit ? 'Update Social Media': 'Add Social Media',
                      fct: (){
                        if(kForm.currentState!.validate()){
                            if( widget.isEdit){
                              cubit.editSocialMedia(
                                id: widget.socialMediaModel.id.toString(),
                                name: name??'',
                                link: lineController.text
                              );
                          }else{
                              cubit.addSocialMedia(
                                  name: name??'',
                                  link: lineController.text
                              );
                            }
                        }
                      }),
                  SizedBox(height: SizeData.s20,),
                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessAddSocialMediaState){
            Navigator.of(context).pop();
          }else if(state is SuccessEditSocialMediaState){
            Navigator.of(context).pop();
          }
          else if(state is ErrorAddSocialMediaState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is ErrorEditSocialMediaState){
            showErrorToast(context: context,msg: 'Error Update');
          }
        },
      ),
    );
  }
}
