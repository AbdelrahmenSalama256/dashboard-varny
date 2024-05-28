
import 'package:dasboard_varny/Core/helper/launch_services.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/inventory_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/inventory_report_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:share/share.dart';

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
                  InkWell(
                    onTap: ()async{
                      await launchLink(link: '${ConstantData.pathReportPdf}${cubit.pdfPathInventory}');
                    },
                      child: const Icon(IconlyLight.show)),
                  SizedBox(width: SizeData.s30,),
                  InkWell(
                    onTap: (){
                      Share.share('${ConstantData.pathReportPdf}${cubit.pdfPathInventory}');
                    },
                      child: const Icon(Icons.share)),
                  SizedBox(width: SizeData.s20,),
                ],
              ),
              body:  Column(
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
                            Expanded(child: TextFormField(
                              onEditingComplete: (){
                                if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                  oldTextSearch=searchController.text;
                                  cubit.getSearchInventoryReports(search: searchController.text);
                                }
                              },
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
                                suffixIcon:
                                IconButton(onPressed: (){
                                  if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                    oldTextSearch=searchController.text;
                                    cubit.getSearchInventoryReports(search: searchController.text);
                                  }
                                }, icon:  Icon(Icons.search,color: ColorData.primaryColor,)),
                                contentPadding:const  EdgeInsets.all(5),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide:BorderSide(color:ColorData.whiteColor),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide:BorderSide(color:ColorData.whiteColor),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide:const BorderSide(color:Colors.red),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5),
                                  borderSide: BorderSide(color:ColorData.whiteColor),
                                ),
                              ),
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('Total Amount Sum : ',style: Styles.textStyle70.copyWith(
                            color: ColorData.primaryColor,
                            fontWeight: FontWeightStyles.bold,
                            fontSize: Unit(context).getWidthSize*0.037
                        )),

                        Expanded(
                          child: Text('${cubit.inventoryModel?.totalAmountSum??0.0}',style: Styles.textStyle70.copyWith(
                              color: ColorData.primaryColor,
                              fontWeight: FontWeightStyles.semiBold,
                              fontSize: Unit(context).getWidthSize*0.037
                          )),
                        ),
                      ],
                    ),
                  ),


                  //TotalCustom(title: '',total: (),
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
              )
          );
        },
        listener: (context,state){

        });
  }
}














