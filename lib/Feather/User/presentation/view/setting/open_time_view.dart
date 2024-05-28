

import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class OpenCloseTimeView extends StatefulWidget {
  const OpenCloseTimeView({Key? key}) : super(key: key);

  @override
  State<OpenCloseTimeView> createState() => _OpenCloseTimeViewState();
}

class _OpenCloseTimeViewState extends State<OpenCloseTimeView> {

  TextEditingController openController = TextEditingController();
  TextEditingController closeController = TextEditingController();
  GlobalKey<FormState> kForm = GlobalKey<FormState>();


  @override
  void initState() {
    BlocProvider.of<UserCubit>(context).getTimes();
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
              title: const Text('Working Hours'),
            ),
            body: Padding(
              padding: const EdgeInsets.all(10.0),
              child: (state is LoadingGetTimesState)?
              const LoadingAppCustom():
              Form(
                key: kForm,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10,),
                    Text('Open Time',style: Styles.textStyle16.copyWith(
                      fontSize: Unit(context).getWidthSize*0.032,
                      color: ColorData.blackColor,
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    ),),
                    SizedBox(height: SizeData.s10,),
                    InkWell(
                      onTap: ()async{
                        await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                          builder:(context, child) {
                            return MediaQuery(
                              data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true,),
                              child: child??Container(),
                            );
                          },
                        ).then((value) {
                          if(value!=null){
                            openController.text=DateFormat('HH:mm').format(DateTime(2025,1,1,value.hour,value.minute,));
                          }
                        });
                      },
                      child: InputTextCustom(
                        controller: openController,
                        enabled: false,
                        inputType: TextInputType.number,
                        labelText:'Open Time',
                        validator: (val){
                          if(val!.isEmpty){
                            return 'Please Enter The Open Time';
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 15,),
                    Text('Close Time',style: Styles.textStyle16.copyWith(
                      fontSize: Unit(context).getWidthSize*0.032,
                      color: ColorData.blackColor,
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    ),),
                    SizedBox(height: SizeData.s10,),
                    InkWell(
                      onTap: ()async{
                        await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                          builder:(context, child) {
                            return MediaQuery(
                              data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true,),
                              child: child??Container(),
                            );
                          },
                        ).then((value) {
                          if(value!=null){
                            print(value);
                            closeController.text=DateFormat('HH:mm').format(DateTime(2025,1,1,value.hour,value.minute,));
                          }
                        });
                      },
                      child: InputTextCustom(
                        controller: closeController,
                        enabled: false,
                        inputType: TextInputType.number,
                        labelText:'Close Time',
                        validator: (val){
                          if(val!.isEmpty){
                            return 'Please Enter The Close Time';
                          }
                        },
                      ),
                    ),
                    SizedBox(height: SizeData.s20,),
                    cubit.timeList.isNotEmpty?
                    (state is LoadingDeleteTimesState || state is LoadingEditTimesState)?
                    const LoadingAppCustom():
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: MainButtonCustom(text: 'Delete',fct: ()async{
                            cubit.deleteTimes(id: cubit.timeList[0].id.toString());
                          },),
                        ),
                        SizedBox(width: SizeData.s15,),
                        Expanded(
                          child: MainButtonCustom(text: 'Update',
                            fct: (){
                              if(kForm.currentState!.validate()){
                                cubit.editTimes(openTime: openController.text,
                                    id:  cubit.timeList[0].id.toString(),
                                    closeTime: closeController.text);
                              }
                            },),
                        ),
                      ],
                    ):
                    (state is LoadingAddTimesState)?
                    const LoadingAppCustom():
                    MainButtonCustom(text: 'Add Times',fct: (){
                      if(kForm.currentState!.validate()){
                        cubit.addTimes(openTime: openController.text,
                            closeTime: closeController.text);
                      }
                    }),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessGetTimesState){
            if(BlocProvider.of<UserCubit>(context).timeList.isNotEmpty){
              openController.text= BlocProvider.of<UserCubit>(context).timeList[0].openTime??'';
              closeController.text= BlocProvider.of<UserCubit>(context).timeList[0].closeTime??'';
            }
          }else if(state is SuccessAddTimesState){
            Navigator.pop(context);
          }else if(state is ErrorAddTimesState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is SuccessEditTimesState){
            Navigator.pop(context);
          }else if(state is ErrorEditTimesState){
            showErrorToast(context: context,msg: 'Error update');
          }else if(state is SuccessDeleteTimesState){
            openController.clear();
            closeController.clear();
          }else if(state is ErrorDeleteTimesState){
            showErrorToast(context: context,msg: 'Error Delete');
          }


        });
  }
}
