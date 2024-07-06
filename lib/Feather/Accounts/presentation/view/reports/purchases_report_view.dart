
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
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/flitter_report_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/total_amount_sum_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';

class PurchasesReportView extends StatefulWidget {
  const PurchasesReportView({Key? key}) : super(key: key);

  @override
  State<PurchasesReportView> createState() => _PurchasesReportViewState();
}

class _PurchasesReportViewState extends State<PurchasesReportView> {

  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).clearAllFilter();
    BlocProvider.of<AccountsCubit>(context).getPurchaseReports();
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
                title:const Text('Purchases Reports'),
                actions: [
                  (state is LeadingGetPdfPurchasesState || cubit.pdfPath==null)?
                  Container():
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kPdfView);
                      },
                      child: const Icon(Icons.picture_as_pdf_outlined)),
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
                          FilterReportCustom(),
                          MainButtonCustom(text: 'Search',color: ColorData.whiteColor,
                            fct: (){
                                cubit.getPurchaseReports();
                            },)
                        ],
                      ),
                    ),
                    SizedBox(height: SizeData.s10,),
                    TotalCustom(total: cubit.purchaseModel?.bills?.length??0),
                    SizedBox(height: SizeData.s10,),
                    TotalAmountSumCustom(sumTotal: cubit.purchaseModel?.totalSumPrice??0.0,),
                    SizedBox(height: SizeData.s10,),
                    (state is LeadingGetPurchasesReportsState)?
                    const LoadingAppCustom():
                    ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount:cubit.purchaseModel?.bills?.length??0,
                        itemBuilder: (context,index){
                          double totalPriceBill = 0.0;
                          (cubit.purchaseModel?.bills?[index].products??[]).forEach((element){
                            totalPriceBill += (element.totalPriceOfINQuantity??0);
                          });
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding:EdgeInsets.symmetric(vertical: 8.0,horizontal: SizeData.s20),
                                child: BillCustom(
                                  billModel: cubit.purchaseModel?.bills?[index]??DetailsBillModel(),
                                  index: index,
                                  totalPriceBill: totalPriceBill,
                                ),
                              ),
                              Divider(color: ColorData.blackColor,indent: 2),
                            ],
                          );
                        }),
                  ],
                ),
              )
          );
        },
        listener: (context,state){

        });
  }
}
