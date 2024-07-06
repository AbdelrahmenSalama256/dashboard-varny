
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/order_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:go_router/go_router.dart';
import 'dart:ui'as ui;

import 'package:share_plus/share_plus.dart';


class EditOrderView extends StatefulWidget {
  final OrderModel orderModel;
  const EditOrderView({Key? key, required this.orderModel}) : super(key: key);

  @override
  State<EditOrderView> createState() => _EditOrderViewState();
}

class _EditOrderViewState extends State<EditOrderView> {
  
  double totalPrice= 0;

  @override
  void initState() {
    (widget.orderModel.productList??[]).forEach((element) {
      totalPrice += double.parse(element.totalPrice??'0');
    });
    BlocProvider.of<AccountsCubit>(context).getPdfOrders(idOrder: widget.orderModel.orderGroupId.toString()??'');
    BlocProvider.of<AccountsCubit>(context).selectProductsOrder(widget.orderModel.productList??[]);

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
              leading: InkWell(
                onTap: (){
                  Navigator.pop(context);
                  cubit.getOrders();
                },
                  child: Icon(Icons.arrow_back,)),
              actions: [
                (state is LeadingGetOrdersPdfState || cubit.pdfPath==null)?Container():
                InkWell(
                    onTap: (){
                      GoRouter.of(context).push(AppRouter.kPdfView);
                    },
                    child: const Icon(Icons.picture_as_pdf_outlined)),
                SizedBox(width: SizeData.s20,),
              ],
            ),
            body: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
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
                  SizedBox(height: SizeData.s20,),
                  MainButtonCustom(text: 'Share Location',
                    fct: ()async{
                      Share.share('https://www.google.com/maps/search/?api=1&query=${widget.orderModel.latitude},${widget.orderModel.longitude}');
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

                  Text('Total Price : ${totalPrice.toStringAsFixed(2)}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),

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
                  Text('Date : ${widget.orderModel.createdAt??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),
                  Text('Note : ${widget.orderModel.note??''}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.037,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),

                  ((widget.orderModel.status??'') == 'delivered')?Container():MainButtonCustom(text: 'Delete Order',fct: ()async{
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

                  Text('Products',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor,
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),

                  Text('Total Price Products ${cubit.TotalPriceProductOrders}',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor,
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),



                  ...(cubit.listProductsInOrder).map((e){
                    return Container(
                      margin: EdgeInsets.symmetric(vertical: SizeData.s10),
                      padding: EdgeInsets.symmetric(horizontal: SizeData.s10),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text(e.productName??'',style: Styles.textStyle70.copyWith(
                                    color: ColorData.blackColor,
                                    fontWeight: FontWeightStyles.medium,
                                    fontSize: Unit(context).getWidthSize*0.035,
                                ),),
                              ),
                              SizedBox(width: SizeData.s5,),
                              Directionality(
                                textDirection: ui.TextDirection.ltr,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    IconButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: (){
                                           cubit.addProductsOrder(isAdd: false,idProduct: e.productId??-1);
                                        }, icon: Icon(Icons.remove,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08)),
                                    SizedBox(width: SizeData.s35,),
                                    Text('${ e.quantity}'
                                        ,style: Styles.textStyle16.copyWith(
                                            color: ColorData.blackColor,
                                            fontSize: Unit(context).getWidthSize*0.035,
                                            fontWeight: FontWeightStyles.medium
                                        )),
                                    SizedBox(width: SizeData.s35,),
                                    IconButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: (){
                                          cubit.addProductsOrder(isAdd: true,idProduct: e.productId??-1);
                                        }, icon: Icon(Icons.add,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08))
                                  ],
                                ),
                              ),

                            ],
                          ),
                          SizedBox(height: SizeData.s10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Text('Unit Cost : ${e.unitCostPro}',style: Styles.textStyle16.copyWith(
                                    color: ColorData.blackColor,
                                    fontSize: Unit(context).getWidthSize*0.032,
                                    fontWeight: FontWeightStyles.semiBold
                                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                )),
                              ),
                              SizedBox(width: SizeData.s10,),
                              Expanded(
                                child: Text('Price : ${(double.parse(e.unitCostPro??'0')) * (e.quantity??0)}',style: Styles.textStyle16.copyWith(
                                    color: ColorData.blackColor,
                                    fontSize: Unit(context).getWidthSize*0.032,
                                    fontWeight: FontWeightStyles.semiBold
                                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                )),
                              ),
                            ],
                          ),
                          Divider(color: ColorData.gray4Color,),
                        ],
                      ),
                    );
                  }),

                  SizedBox(height: SizeData.s10,),

                  MainButtonCustom(text: 'Add New Product',
                    fct: ()async{
                    GoRouter.of(context).push(AppRouter.kSearchProductBillView,extra: true);

                    },),

                  SizedBox(height: SizeData.s40,),

                  (state is LeadingEditOrdersState)?
                  LoadingAppCustom():MainButtonCustom(text: 'Edit Order',
                    fct: ()async{
                    cubit.editOrder(
                        idOrder: widget.orderModel.orderGroupId.toString(),
                        phone: widget.orderModel.customerPhone??'',
                        note: widget.orderModel.customerPhone??'',
                        address: widget.orderModel.customerAddress??'',
                        latitude: widget.orderModel.latitude??'',
                        longitude:widget.orderModel.longitude??'',
                    );

                    },),



                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessEditOrdersState){
            BlocProvider.of<AccountsCubit>(context).getOrders();
            Navigator.pop(context);

          }else if(state is ErrorEditOrdersState){
            showErrorToast(context: context,msg: 'Error Edit Order');
          }else if(state is FiledEditOrdersState){
            showErrorToast(context: context,msg: state.msg??'');
          }

        });
  }
}
