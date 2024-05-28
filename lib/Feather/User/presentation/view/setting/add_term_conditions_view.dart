
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/User/date/model/policy_model.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddTermAndConditionsView extends StatefulWidget {
  final PolicyModel policyModel;
  final bool isEdit;
  final bool isTerm;
  const AddTermAndConditionsView({Key? key, required this.policyModel, required this.isEdit, required this.isTerm}) : super(key: key);

  @override
  State<AddTermAndConditionsView> createState() => _AddTermAndConditionsViewState();
}

class _AddTermAndConditionsViewState extends State<AddTermAndConditionsView> {

  final TextEditingController titleArController=TextEditingController();
  final TextEditingController titleEnController=TextEditingController();
  final TextEditingController contactArController=TextEditingController();
  final TextEditingController contactEnController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  FocusNode titleArFocus=FocusNode();
  FocusNode titleEnFocus=FocusNode();
  FocusNode contactArFocus=FocusNode();
  FocusNode contactEnFocus=FocusNode();

  @override
  void initState() {
    if(widget.isEdit){
      titleArController.text = widget.policyModel.titleAr??'';
      titleEnController.text = widget.policyModel.title??'';
      contactArController.text = widget.policyModel.contentAr??'';
      contactEnController.text = widget.policyModel.content??'';
    }
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text(widget.isTerm?(widget.isEdit ?'Update Term And Conditions' :'Add Term And Conditions'):(widget.isEdit ?'Update About Website' :'Add About Website')),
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

                  Text('Arabic Title',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleArController,
                    focusNode: titleArFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(titleEnFocus),
                    inputType: TextInputType.text,
                    labelText:'Arabic Title',
                  ),
                  SizedBox(height: SizeData.s15,),


                  Text('English Title',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleEnController,
                    focusNode: titleEnFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(contactArFocus),
                    inputType: TextInputType.text,
                    labelText: 'English Title',
                  ),

                  SizedBox(height: SizeData.s15,),

                  Text('Arabic Contact',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: contactArController,
                    focusNode: contactArFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(contactEnFocus),
                    inputType: TextInputType.text,
                    mixLine: 5,
                    labelText:'Arabic Contact',
                  ),
                  SizedBox(height: SizeData.s15,),


                  Text('English Contact',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: contactEnController,
                    focusNode: contactEnFocus,
                    mixLine: 5,
                    inputType: TextInputType.text,
                    labelText: 'English Contact',
                  ),
                  SizedBox(height: SizeData.s15,),



                  SizedBox(height: SizeData.s20,),
                  (state is LoadingAddPolicyState || state is LoadingEditPolicyState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text:widget.isTerm?( widget.isEdit ? 'Update Term And Conditions': 'Add Term And Conditions'):( widget.isEdit ? 'Update About WebSite': 'Add About WebSite'),
                      fct: (){
                        if(kForm.currentState!.validate()){
                          if(widget.isTerm){
                            if( widget.isEdit){
                              cubit.editTermConditions(
                                id: widget.policyModel.id.toString(),
                                titleAr: titleArController.text,
                                titleEn: titleEnController.text,
                                contactEn: contactEnController.text,
                                contactAr: contactArController.text,
                              );
                            }
                            else{
                              cubit.addTermConditions(
                                titleAr: titleArController.text,
                                titleEn: titleEnController.text,
                                contactEn: contactEnController.text,
                                contactAr: contactArController.text,
                              );
                            }
                          }else{
                            if( widget.isEdit){
                              cubit.editAboutWebsite(
                                id: widget.policyModel.id.toString(),
                                titleAr: titleArController.text,
                                titleEn: titleEnController.text,
                                contactEn: contactEnController.text,
                                contactAr: contactArController.text,
                              );
                            }
                            else{
                              cubit.addAboutWebsite(
                                titleAr: titleArController.text,
                                titleEn: titleEnController.text,
                                contactEn: contactEnController.text,
                                contactAr: contactArController.text,
                              );
                            }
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
          if(state is SuccessAddPolicyState){
            Navigator.of(context).pop();
          }else if(state is SuccessEditPolicyState){
            Navigator.of(context).pop();
          }
          else if(state is ErrorAddPolicyState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is ErrorEditPolicyState){
            showErrorToast(context: context,msg: 'Error Update');
          }
        },
      ),
    );
  }
}
