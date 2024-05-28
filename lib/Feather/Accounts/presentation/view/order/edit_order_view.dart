
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/launch_services.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/order_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:iconly/iconly.dart';
import 'package:share/share.dart';

class EditOrderView extends StatefulWidget {
  final OrderModel orderModel;
  const EditOrderView({Key? key, required this.orderModel}) : super(key: key);

  @override
  State<EditOrderView> createState() => _EditOrderViewState();
}

class _EditOrderViewState extends State<EditOrderView> {

  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).getPdfOrders(idOrder: widget.orderModel.orderGroupId.toString()??'');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit =AccountsCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
            appBar: AppBar(
              title:const Text('Details Orders'),
              actions: [
                (state is LeadingGetOrdersPdfState || cubit.pdfOrder=='')?Container():
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: SizeData.s15,),
                    InkWell(
                        onTap: ()async{
                          await launchLink(link: '${ConstantData.pathReportPdf}${cubit.pdfOrder}');
                        },
                        child: const Icon(IconlyLight.show)),
                    SizedBox(width: SizeData.s15,),
                    InkWell(
                        onTap: (){
                          Share.share('${ConstantData.pathReportPdf}${cubit.pdfOrder}');
                        },
                        child: const Icon(Icons.share)),
                  ],
                ),
                SizedBox(width: SizeData.s20,),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.all(SizeData.s20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Customer',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor,
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s15,),
                  Text('Customer Name : ${widget.orderModel.customerName??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('Address : ${widget.orderModel.customerAddressAdd??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('Phone : ${widget.orderModel.customerPhone??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('Email : ${widget.orderModel.customerEmail??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s20,),
                  MainButtonCustom(text: 'Call Customer',
                    fct: ()async{
                      var number = widget.orderModel.customerPhone??''; //set the number here
                      bool? res = await FlutterPhoneDirectCaller.callNumber(number);
                  },),

                  SizedBox(height: SizeData.s10,),
                  Divider(color: ColorData.blackColor,indent: 2),
                  SizedBox(height: SizeData.s10,),

                  Text('Details Order',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor,
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s15,),

                  Text('Payment Method : ${widget.orderModel.paymentStatus??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('States : ${widget.orderModel.status?.trim()??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.primaryColor,
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('Date : ${widget.orderModel.updatedAt??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  MainButtonCustom(text: 'Delete Order',fct: ()async{
                    showDialog(context: context,
                        barrierDismissible: false,
                        builder: (context){
                          return Dialogs.showDefaultDialog(
                              title: 'Delete This Order',
                              context: context,
                              subTitle: 'You Sure Delete This Order',
                              fun: (){
                                cubit.deleteOrders(idOrder: widget.orderModel.orderGroupId.toString()??'');
                                Navigator.pop(context);
                                Navigator.pop(context);
                              });
                        });
                  },),

                  SizedBox(height: SizeData.s10,),
                  Divider(color: ColorData.blackColor,indent: 2),
                  SizedBox(height: SizeData.s10,),

                 /* ...(widget.orderModel.productList??[]).map((e){
                    return CardProductCustom(productModel: e, pageName: '');
                  }),*/

                  SizedBox(height: SizeData.s10,),

                  MainButtonCustom(text: 'Edit Order',
                    fct: ()async{

                    },),



                ],
              ),
            ),
          );
        },
        listener: (context,state){});
  }
}
