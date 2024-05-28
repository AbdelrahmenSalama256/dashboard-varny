
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/function/sheet_change_status_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OrderView extends StatefulWidget {
  const OrderView({Key? key}) : super(key: key);

  @override
  State<OrderView> createState() => _OrderViewState();
}

class _OrderViewState extends State<OrderView> {

  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).getOrders();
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
                title:const Text('Orders'),
              ),
              body:  Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.orderList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetOrdersState|| state is LeadingDeleteOrdersState )?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.orderList.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: InkWell(
                              onTap: (){
                                GoRouter.of(context).push(AppRouter.kEditOrderView,
                                    extra: {
                                      'OrderModel':cubit.orderList[index],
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
                                            Text('Customer Name : ${cubit.orderList[index].customerName??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Address : ${cubit.orderList[index].customerAddressAdd??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Payment Method : ${cubit.orderList[index].paymentStatus??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('States : ${cubit.orderList[index].status?.trim()??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.primaryColor,
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Date : ${cubit.orderList[index].updatedAt??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                          ],
                                        ),
                                        SizedBox(height: SizeData.s10,),
                                        MainButtonCustom(text: 'Change Status',fct: ()async{
                                          buildChangeStatusOrderSheet(idOrder: cubit.orderList[index].orderGroupId.toString(),context: context,orderStatus: cubit.orderList[index].status??'');
                                        },),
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

