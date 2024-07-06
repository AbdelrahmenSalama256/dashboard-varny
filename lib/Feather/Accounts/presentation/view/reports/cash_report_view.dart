
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/assets_data.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/flitter_report_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';

class CashReportView extends StatefulWidget {
  const CashReportView({Key? key}) : super(key: key);

  @override
  State<CashReportView> createState() => _CashReportViewState();
}

class _CashReportViewState extends State<CashReportView> {


  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).clearAllFilter();
    BlocProvider.of<AccountsCubit>(context).getCashReports();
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
                title:const Text('Cash Reports'),
              ),
              body:  SingleChildScrollView(
                padding: EdgeInsets.zero,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: SizeData.s15 ,vertical: SizeData.s10),
                      color: ColorData.primaryColor,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FilterReportCustom(),
                          MainButtonCustom(text: 'Search',color: ColorData.whiteColor,
                            fct: (){
                                cubit.getCashReports();
                            },)
                        ],
                      ),
                    ),
                    SizedBox(height: SizeData.s10,),

                    SizedBox(height: SizeData.s10,),
                    (state is LeadingGetCashReportsState)?
                    const LoadingAppCustom():
                    Card(
                      elevation: 5,
                      color: ColorData.whiteColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(SizeData.s10)
                      ),
                      margin: EdgeInsets.all(SizeData.s15),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Total Cash',style: Styles.textStyle70.copyWith(
                                    color: ColorData.blackColor,
                                    fontWeight: FontWeightStyles.medium,
                                    fontSize: Unit(context).getWidthSize*0.04
                                )),
                                SizedBox(height: SizeData.s5,),
                                Text('${cubit.cashModel?.netRevenue??''} EGP',style: Styles.textStyle70.copyWith(
                                    color: ColorData.primaryColor,
                                    fontWeight: FontWeightStyles.medium,
                                    fontSize: Unit(context).getWidthSize*0.05
                                )),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
          );
        },
        listener: (context,state){

        });
  }
}
