
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilterReportCustom extends StatelessWidget {
  const FilterReportCustom({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit = AccountsCubit.get(context);
      return Column(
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
                print(val);
                if(val == 'custom'){
                  cubit.changeShowFilters(true);
                }else{
                  cubit.changeShowFilters(false);
                }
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
        ],
      );
    });
  }
}
