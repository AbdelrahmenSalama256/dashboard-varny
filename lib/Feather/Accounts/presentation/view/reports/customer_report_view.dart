
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomerReportView extends StatefulWidget {
  const CustomerReportView({Key? key}) : super(key: key);

  @override
  State<CustomerReportView> createState() => _CustomerReportViewState();
}

class _CustomerReportViewState extends State<CustomerReportView> {

  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).getCustomerReports();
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
                title:const Text('Customer Reports'),
              ),
              body:  Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TotalCustom(total: cubit.customerList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetInventoryReportsState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.customerList.length,
                        itemBuilder: (context,index){
                          return Column(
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
                                  Text('Name : ${cubit.customerList[index].name??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.blackColor.withOpacity(0.7),
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )),
                                  SizedBox(height: SizeData.s10,),
                                  Text('Phone: ${cubit.customerList[index].phone??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.blackColor.withOpacity(0.7),
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )),
                                  SizedBox(height: SizeData.s10,),
                                  Text('Address : ${cubit.customerList[index].address??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.blackColor.withOpacity(0.7),
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )),
                                  SizedBox(height: SizeData.s10,),
                                  Text('Register Date : ${cubit.customerList[index].registerDate??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.blackColor.withOpacity(0.7),
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )),
                                  SizedBox(height: SizeData.s10,),
                                  Text('Order Count : ${cubit.customerList[index].orderCount??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.primaryColor,
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )),
                                  SizedBox(height: SizeData.s10,),
                                  ((cubit.customerList[index].lastOrderDate??'')!='')?Text('Last Order Date : ${cubit.customerList[index].lastOrderDate??''}',style: Styles.textStyle16.copyWith(
                                      color: ColorData.blackColor.withOpacity(0.7),
                                      fontSize: Unit(context).getWidthSize*0.045,
                                      fontWeight: FontWeightStyles.semiBold
                                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                  )):Container(),

                                ],
                              ),
                              SizedBox(height: SizeData.s10,),
                            ],
                          ),
                          ),

                              Divider(color: ColorData.blackColor,indent: 2),
                            ],
                          );
                        }),
                  ),
                ],
              )
          );
        },
        listener: (context,state){});
  }
}
