
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/bill_csutom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BillView extends StatefulWidget {
  const BillView({Key? key}) : super(key: key);

  @override
  State<BillView> createState() => _BillViewState();
}

class _BillViewState extends State<BillView> {

  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).getBills();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit = AccountsCubit.get(context);
          return Scaffold(
              backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title:const Text('Bills'),
                centerTitle: true,
                actions: [
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kAddBillView,
                            extra: {
                              'DetailsBillModel':DetailsBillModel(),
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
                  TotalCustom(total: cubit.billList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetBillsState || state is LeadingDeleteBillsState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.billList.length,
                        itemBuilder: (context,index){
                          double totalPriceBill = 0.0;
                          (cubit.billList[index].products??[]).forEach((element){
                            totalPriceBill += (element.totalPriceOfINQuantity??0);
                          });

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: InkWell(
                              onTap: (){
                                GoRouter.of(context).push(AppRouter.kAddBillView,
                                    extra: {
                                      'DetailsBillModel':cubit.billList[index],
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
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            BillCustom(
                                              billModel: cubit.billList[index],
                                              index: index,
                                              totalPriceBill: totalPriceBill,
                                            ),
                                            MainButtonCustom(text: 'Delete Bill',fct: (){
                                              showDialog(context: context,
                                                  barrierDismissible: false,
                                                  builder: (context){
                                                    return Dialogs.showDefaultDialog(
                                                        title: 'Delete This Bill',
                                                        context: context,
                                                        subTitle: 'You Sure Delete This Bill',
                                                        fun: (){
                                                          cubit.deleteBill(id: cubit.billList[index].id.toString());
                                                          Navigator.pop(context);
                                                        });
                                                  });
                                            },),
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
