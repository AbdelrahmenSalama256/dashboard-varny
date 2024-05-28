

import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/assets_data.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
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
                actions: [
                  InkWell(
                      onTap: (){
                        cubit.changeShowFilters();
                      },
                      child: const Icon(IconlyLight.filter)),
                  SizedBox(width: SizeData.s20,),
                ],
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
                          DropdownCustom(
                              color: ColorData.whiteColor,
                              value: cubit.filter,
                              items: [
                                ...ConstantData.listFlitter.map((e){
                                  return DropdownMenuItem(
                                      value: e,
                                      child: Text(e,)
                                  );}),
                              ],
                              onChanged: (val){
                                cubit.changeFilter(newFilter: val.toString());
                              }

                          ),
                          (cubit.isShowFilters)?
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: SizeData.s10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: (){
                                        showDatePicker(context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2010),
                                            builder: (context,child){
                                              return Theme(
                                                data: Theme.of(context).copyWith(
                                                  colorScheme: ColorScheme.light(
                                                    primary: ColorData.primaryColor, // header background color
                                                    onPrimary:ColorData.whiteColor, // header text color
                                                    onSurface: ColorData.primaryColor, // body text color
                                                  ),
                                                  textButtonTheme: TextButtonThemeData(
                                                    style: TextButton.styleFrom(
                                                      foregroundColor: ColorData.primaryColor, // button text color
                                                    ),
                                                  ),
                                                ),
                                                child: child!,
                                              );
                                            },
                                            lastDate: DateTime(2030))
                                            .then((value){
                                          if(value!=null){
                                            cubit.changeStartDateFilter(date: value);
                                          }
                                        });

                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(SizeData.s15),
                                        decoration: BoxDecoration(
                                          color: ColorData.whiteColor,
                                          borderRadius: BorderRadius.circular(SizeData.s12),
                                        ),
                                        child: Text(cubit.startDateFilter??'Start Date',
                                            style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor,
                                                fontSize: Unit(context).getWidthSize*0.035
                                            )),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10,),
                                  InkWell(
                                      onTap: (){
                                        cubit.clearStartDateFilter();
                                      },
                                      child: Icon(Icons.clear,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,))

                                ],
                              ),
                              SizedBox(height: SizeData.s10,),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: (){
                                        showDatePicker(context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2010),
                                            builder: (context,child){
                                              return Theme(
                                                data: Theme.of(context).copyWith(
                                                  colorScheme: ColorScheme.light(
                                                    primary: ColorData.primaryColor, // header background color
                                                    onPrimary:ColorData.whiteColor, // header text color
                                                    onSurface: ColorData.primaryColor, // body text color
                                                  ),
                                                  textButtonTheme: TextButtonThemeData(
                                                    style: TextButton.styleFrom(
                                                      foregroundColor: ColorData.primaryColor, // button text color
                                                    ),
                                                  ),
                                                ),
                                                child: child!,
                                              );
                                            },
                                            lastDate: DateTime(2030))
                                            .then((value){
                                          if(value!=null){
                                            cubit.changeEndDateFilter(date: value);
                                          }
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(SizeData.s15),
                                        decoration: BoxDecoration(
                                          color: ColorData.whiteColor,
                                          borderRadius: BorderRadius.circular(SizeData.s12),
                                        ),
                                        child: Text(cubit.endDateFilter??'End Date',
                                            style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor,
                                                fontSize: Unit(context).getWidthSize*0.035
                                            )),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10,),
                                  InkWell(
                                      onTap: (){
                                        cubit.clearEndDateFilter();
                                      },
                                      child: Icon(Icons.clear,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,))

                                ],
                              ),
                            ],
                          ):Container(),

                          SizedBox(height: SizeData.s10,),
                          MainButtonCustom(text: 'Get Cash',color: ColorData.whiteColor,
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
                            Image.asset(AssetsData.moneyImage,
                            height: Unit(context).getWidthSize*0.2,
                              width: Unit(context).getWidthSize*0.2,
                            ),
                            SizedBox(width: SizeData.s20,),
                            Column(
                              children: [
                                Text('Saving',style: Styles.textStyle70.copyWith(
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
