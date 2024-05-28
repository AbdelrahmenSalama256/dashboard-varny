
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/User/date/model/policy_model.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_cubit.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_term_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TermAndConditionsView extends StatefulWidget {
  final bool isTerm;
  const TermAndConditionsView({Key? key, required this.isTerm}) : super(key: key);

  @override
  State<TermAndConditionsView> createState() => _TermAndConditionsViewState();
}

class _TermAndConditionsViewState extends State<TermAndConditionsView> {

  @override
  void initState() {
    if(widget.isTerm){
      BlocProvider.of<UserCubit>(context).getTermConditions();
    }else{
      BlocProvider.of<UserCubit>(context).getAboutWebsite();
    }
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
                title:Text(widget.isTerm?'Term And Conditions':'About WebSite'),
                actions: [
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kAddTermAndConditionsView,
                            extra: {
                              'PolicyModel':PolicyModel(),
                              'IsEdit':false,
                              'IsTerm':widget.isTerm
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
                  TotalCustom(total: cubit.policyList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LoadingGetPolicyState|| state is SuccessDeletePolicyState )?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.policyList.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: InkWell(
                              onTap: (){
                                GoRouter.of(context).push(AppRouter.kAddTermAndConditionsView,
                                    extra: {
                                      'PolicyModel':cubit.policyList[index],
                                      'IsEdit':true,
                                      'IsTerm':widget.isTerm
                                    });
                              },
                              child:  CardTermCustom(
                                policyModel: cubit.policyList[index],
                                isTerm: widget.isTerm,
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
