
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/order_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/card_product_bill_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/function/sheet_add_product_bill.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

class SearchProductBillView extends StatefulWidget {
  final bool isOrder;
  const SearchProductBillView({Key? key, required this.isOrder}) : super(key: key);

  @override
  State<SearchProductBillView> createState() => _SearchProductBillViewState();
}

class _SearchProductBillViewState extends State<SearchProductBillView> {

  @override

  final TextEditingController searchController=TextEditingController();
  FocusNode focusNode = FocusNode();
  String oldTextSearch='';

  @override
  void initState() {
    oldTextSearch='';
    BlocProvider.of<AccountsCubit>(context).getProductsBill();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text('Search in  product'),
      ),
      body: BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit=AccountsCubit.get(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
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
                            cubit.ChangeSearchWithBarCode(val: false);
                            if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                              oldTextSearch=searchController.text;
                              cubit.getProductsBill(search: searchController.text);
                            }
                          },
                          onTap: (){
                            if(searchController.selection == TextSelection.fromPosition(TextPosition(offset: searchController.text.length -1))){
                              searchController.selection = TextSelection.fromPosition(TextPosition(offset: searchController.text.length));
                            }
                          },
                          focusNode: focusNode,
                          autofocus: true,
                          textInputAction:TextInputAction.next,
                          keyboardType:TextInputType.text ,
                          controller: searchController,
                          textAlign: TextAlign.start,
                          style:  TextStyle(
                            color: const Color(0XFF090A0A),
                            fontWeight: FontWeight.w400,
                            fontSize: Unit(context).getWidthSize*0.035,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Search Products',
                            hintStyle: Styles.textStyle16.copyWith(
                              fontSize: Unit(context).getWidthSize*0.035,
                              color: ColorData.blackColor,
                              // fontFamily: context.locale == const Locale('ar')? Styles.fontFamily2:Styles.fontFamily
                            ),
                            filled: true,
                            fillColor: ColorData.whiteColor,
                            suffixIcon:
                            IconButton(onPressed: (){
                              cubit.ChangeSearchWithBarCode(val: false);
                              if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                oldTextSearch=searchController.text;
                                cubit.getProductsBill(search: searchController.text);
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
                        SizedBox(width: SizeData.s10,),
                        InkWell(
                          onTap: ()async{
                            cubit.ChangeSearchWithBarCode(val: true);
                            var res = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SimpleBarcodeScannerPage(),
                                ));
                            setState(() {
                              if (res is String) {
                                searchController.text = res;
                              }
                            },);
                            cubit.getProductsBill(search: searchController.text);
                          },
                          child: Icon(IconlyLight.scan,color: ColorData.whiteColor,
                            size: Unit(context).getWidthSize*0.1,),
                        )
                      ],
                    ),
                  ],
                ),
              ),


              SizedBox(height: SizeData.s10,),
              TotalCustom(total: cubit.productBillList.length),
              SizedBox(height: SizeData.s10,),

              (state is LeadingGetProductsBillState)?
              const LoadingAppCustom():
              Expanded(
                child: ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.productBillList.length,
                    itemBuilder: (context,index){
                      return Column(
                        children: [
                          InkWell(
                            onTap: (){

                              if(widget.isOrder){
                                cubit.selectOnlyProductsOrder(ProductOrderModel(
                                  quantity: 1,
                                  orderId: 0,
                                  productId: cubit.productBillList[index].id??0,
                                  productName: cubit.productBillList[index].nameEn??'',
                                  totalPrice: cubit.productBillList[index].unitCost??'',
                                  unitCostPro: cubit.productBillList[index].unitCost??'',
                                ));
                                Navigator.of(context).pop();
                              }else{
                                buildAddProductBillSheet(
                                  context: context,
                                  image: cubit.productBillList[index].productImg??'',
                                  nameAr: cubit.productBillList[index].nameAr??'',
                                  nameEn: cubit.productBillList[index].nameEn??'',
                                  isAdd: !(cubit.productBill.any((element) => element.id == cubit.productBillList[index].id)),
                                  id: cubit.productBillList[index].id??0,
                                  inQty: (cubit.productBill.any((element) => element.id == cubit.productBillList[index].id))?cubit.productBill[index].inQty:0,
                                  unitCost: (cubit.productBill.any((element) => element.id == cubit.productBillList[index].id))?cubit.productBill[index].unitCost??0.0:0.0,
                                );
                              }
                            },
                            child: CardProductBillCustom(
                              image: cubit.productBillList[index].productImg??'',
                              nameAr: cubit.productBillList[index].nameAr??'',
                              nameEn: cubit.productBillList[index].nameEn??'',
                            ),
                          ),
                          Divider(color: ColorData.gray4Color,indent: 3),
                        ],
                      );
                    }),
              )



            ],
          );
        },
        listener: (context,state){

        },
      ),
    );
  }
}
