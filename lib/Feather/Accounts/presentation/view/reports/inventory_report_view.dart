
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_search_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/inventory_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/inventory_report_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/total_amount_sum_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class InventoryReportView extends StatefulWidget {
  const InventoryReportView({Key? key}) : super(key: key);

  @override
  State<InventoryReportView> createState() => _InventoryReportViewState();
}

class _InventoryReportViewState extends State<InventoryReportView> {

  final TextEditingController searchController=TextEditingController();
  FocusNode focusNode = FocusNode();
  String oldTextSearch='';

  @override
  void initState() {
    oldTextSearch='';
    BlocProvider.of<AccountsCubit>(context).getPdfInventoryReports();
    BlocProvider.of<AccountsCubit>(context).getInventoryReports();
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
                title:const Text('Inventory Reports'),
                actions: [
                  (state is LeadingGetPdfInventoryState || cubit.pdfPath==null)?Container():
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kPdfView);
                      },
                      child: const Icon(Icons.picture_as_pdf_outlined)),
                  SizedBox(width: SizeData.s20,),
                ],
              ),
              body:  GestureDetector(
                onTap: (){
                  FocusScope.of(context).requestFocus(FocusNode());
                },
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(child: InputSearchCustom(
                                 onChanged: (val){
                                   if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                     oldTextSearch=searchController.text;
                                     cubit.getSearchInventoryReports(search: searchController.text);
                                   }
                                 },
                                fct: (){
                                  if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                    oldTextSearch=searchController.text;
                                    cubit.getSearchInventoryReports(search: searchController.text);
                                  }
                                },
                                searchController: searchController,
                                focusNode: focusNode,
                              )),
                              const SizedBox(width: 10,),
                              InkWell(
                                  onTap: (){
                                    focusNode.unfocus();
                                    searchController.clear();
                                    cubit.getInventoryReports();
                                  },
                                  child: Icon(Icons.refresh,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,))

                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: SizeData.s10,),
                    TotalCustom(total: (cubit.inventoryModel?.inventoryList??[]).length),
                    SizedBox(height: SizeData.s10,),
                    TotalAmountSumCustom(sumTotal: cubit.inventoryModel?.totalAmountSum??0.0,),
                    SizedBox(height: SizeData.s10,),
                    (state is LeadingGetInventoryReportsState)?
                    const LoadingAppCustom():
                    Expanded(
                      child: ListView.builder(
                          padding: EdgeInsets.zero,
                          physics: const BouncingScrollPhysics(),
                          itemCount: cubit.inventoryModel?.inventoryList?.length,
                          itemBuilder: (context,index){
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InventoryReportCustom(inventoryModel: cubit.inventoryModel?.inventoryList?[index]??InventoryModel(),index: index+1),
                                  Divider(color: ColorData.blackColor,indent: 2),
                                ],
                              ),
                            );
                          }),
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














