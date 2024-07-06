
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
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/flitter_report_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/total_amount_sum_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';

class SalesReportView extends StatefulWidget {
  const SalesReportView({Key? key}) : super(key: key);

  @override
  State<SalesReportView> createState() => _SalesReportViewState();
}

class _SalesReportViewState extends State<SalesReportView> {

  final TextEditingController searchController=TextEditingController();
  FocusNode focusNode = FocusNode();
  String oldTextSearch='';

  @override
  void initState() {
    oldTextSearch='';
    BlocProvider.of<AccountsCubit>(context).clearAllFilter();
    BlocProvider.of<AccountsCubit>(context).getSalesReports();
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
                title:const Text('Sales Reports'),
                actions: [
                  (cubit.isShowSearchSales || state is LeadingGetPdfSalesState || cubit.pdfPath==null)?Container():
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
                          (cubit.isShowSearchSales)?Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(child: TextFormField(
                                    onTap: (){
                                      if(searchController.selection == TextSelection.fromPosition(TextPosition(offset: searchController.text.length -1))){
                                        searchController.selection = TextSelection.fromPosition(TextPosition(offset: searchController.text.length));
                                      }
                                    },
                                    textInputAction:TextInputAction.next,
                                    keyboardType:TextInputType.text ,
                                    controller: searchController,
                                    textAlign: TextAlign.start,
                                    focusNode: focusNode,
                                    style:  TextStyle(
                                      color: const Color(0XFF090A0A),
                                      fontWeight: FontWeight.w400,
                                      fontSize: Unit(context).getWidthSize*0.035,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: 'Search In Report',
                                      hintStyle: Styles.textStyle16.copyWith(
                                        fontSize: Unit(context).getWidthSize*0.035,
                                        color: ColorData.blackColor,
                                        // fontFamily: context.locale == const Locale('ar')? Styles.fontFamily2:Styles.fontFamily
                                      ),
                                      filled: true,
                                      fillColor: ColorData.whiteColor,
                                      suffixIcon: Icon(Icons.search,color: ColorData.primaryColor,),
                                      contentPadding:const  EdgeInsets.all(5),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:BorderSide(color:ColorData.whiteColor),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:BorderSide(color:ColorData.whiteColor),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide:const BorderSide(color:Colors.red),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        borderSide: BorderSide(color:ColorData.whiteColor),
                                      ),
                                    ),
                                  )),
                                  const SizedBox(width: 10,),
                                  InkWell(
                                      onTap: (){
                                        focusNode.unfocus();
                                        searchController.clear();
                                        cubit.clearAllFilter();
                                        cubit.getSalesReports();
                                      },
                                      child: Icon(Icons.refresh,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,)),
                                  const SizedBox(width: 10,),
                                ],
                              ),
                              SizedBox(height: SizeData.s10,),
                            ],
                          ):Container(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: MainButtonCustom(text: 'Search',color: ColorData.whiteColor,
                                  fct: (){
                                  if(cubit.isShowSearchSales){
                                    if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                      oldTextSearch=searchController.text;
                                      cubit.getSearchSalesReports(search: searchController.text);
                                    }
                                  }else{
                                    cubit.getSalesReports();
                                  }
                                  },),
                              ),
                              SizedBox(width: SizeData.s20,),
                              InkWell(
                                  onTap: (){
                                    cubit.changeShowSearchSales();
                                  },
                                  child:Icon(!(cubit.isShowSearchSales)?IconlyLight.search:Icons.search_off_rounded,color: ColorData.whiteColor,)),
                              SizedBox(width: SizeData.s10,),

                            ],
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: SizeData.s10,),
                    TotalCustom(total: cubit.salesList.length),
                    SizedBox(height: SizeData.s10,),
                    TotalAmountSumCustom(sumTotal: cubit.totalSumSalesReport),

                    SizedBox(height: SizeData.s10,),
                    (state is LeadingGetSalesReportsState)?
                    const LoadingAppCustom():
                    ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: cubit.salesList.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                                      SizedBox(height: SizeData.s10,),
                                      Text('${index + 1} - Products : ${cubit.salesList[index].nameEn??''}',style: Styles.textStyle16.copyWith(
                                          color: ColorData.blackColor.withOpacity(0.7),
                                          fontSize: Unit(context).getWidthSize*0.045,
                                          fontWeight: FontWeightStyles.semiBold
                                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                      )),
                                      SizedBox(height: SizeData.s10,),

                                      Text('Qty : ${cubit.salesList[index].totalQuantity??''}',style: Styles.textStyle16.copyWith(
                                          color: ColorData.blackColor.withOpacity(0.7),
                                          fontSize: Unit(context).getWidthSize*0.045,
                                          fontWeight: FontWeightStyles.semiBold
                                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                      )),
                                      SizedBox(height: SizeData.s10,),

                                      Text('Amount : ${cubit.salesList[index].totalPrice??''}',style: Styles.textStyle16.copyWith(
                                          color: ColorData.primaryColor,
                                          fontSize: Unit(context).getWidthSize*0.045,
                                          fontWeight: FontWeightStyles.semiBold
                                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                      )),
                                      SizedBox(height: SizeData.s10,),
                                    ],
                                  ),
                                ),
                                Divider(color: ColorData.blackColor,indent: 2),
                              ],
                            ),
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
