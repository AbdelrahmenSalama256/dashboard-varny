
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_arrival_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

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
                  (state is LeadingGetBillsState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.billList.length,
                        itemBuilder: (context,index){
                          double totalPriceBill = 0.0;
                          (cubit.billList[index].products??[]).forEach((element){
                            totalPriceBill = (element.inQty??0) * (double.parse(element.unitCost??'0.0'));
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
                                            Text('Bill Number : ${index+1}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Vendor : ${cubit.billList[index].vendorModel?.name??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Payment  : ${cubit.billList[index].paymentMethod??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Date : ${DateFormat('yyyy:MM:dd , HH:mm').format(DateTime.parse(cubit.billList[index].updatedAt??''))}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Total Price : ${totalPriceBill.toStringAsFixed(2)}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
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
