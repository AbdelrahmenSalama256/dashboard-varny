
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/card_product_bill_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/widget/function/sheet_add_product_bill.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconly/iconly.dart';
import 'package:share/share.dart';

class AddBillView extends StatefulWidget {
  final DetailsBillModel detailsBillModel;
  final bool isEdit;
  const AddBillView({Key? key, required this.detailsBillModel, required this.isEdit,}) : super(key: key);

  @override
  State<AddBillView> createState() => _AddBillViewState();
}

class _AddBillViewState extends State<AddBillView> {

  GlobalKey<FormState> kForm=GlobalKey<FormState>();


  List<String> paymentMethodList= ['one_week','two_week','one_month','cash'];
  String ? paymentMethod;
  String ? vendorId;


  @override
  void initState() {
    BlocProvider.of<AccountsCubit>(context).clearProduct();
    BlocProvider.of<AccountsCubit>(context).getVendors();
    if(widget.isEdit){
      paymentMethod = widget.detailsBillModel.paymentMethod??'';
      vendorId = (widget.detailsBillModel.vendorId??-1).toString();

      widget.detailsBillModel.products?.forEach((element) {
        print(element.productImg??'');
        BlocProvider.of<AccountsCubit>(context).addBillProduct(
            id: element.id??-1,
            nameAr: element.nameAr??'',
            nameEn:  element.nameEn??element.name??'',
            image: element.image??'',
            inQty:  element.inQty??-1,
            unitCost: double.parse(element.unitCost??'0.0'),
        );
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text((widget.isEdit ?'Update Bill' :'Add Bill')),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: (){
            showDialog(context: context,
                barrierDismissible: false,
                builder: (context){
                  return Dialogs.showDefaultDialog(
                      title: 'Back Bill',
                      context: context,
                      subTitle: 'You Sure Back Bill',
                      fun: (){
                        Navigator.pop(context);
                        Navigator.pop(context);
                      });
                });
          },
        ),
      ),
      body: BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit=AccountsCubit.get(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(SizeData.s20),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: kForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text('Vendor',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.037,
                    fontWeight: FontWeightStyles.semiBold,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),

                  (state is LeadingGetVendorState)?
                  LoadingAppCustom():
                  DropdownSearch<String>(
                    mode: Mode.MENU,
                    hint: 'Choose Vendor',
                    showSearchBox: true,
                    showSelectedItem: true,
                    dropdownSearchDecoration: InputDecoration(
                      filled: true,
                      fillColor: ColorData.whiteColor,
                      contentPadding: const EdgeInsets.all(5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide:BorderSide(color:ColorData.purpleColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide:BorderSide(color:ColorData.purpleColor),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide:const BorderSide(color:Colors.red),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide(color:ColorData.primaryColor),
                      ),
                    ),
                    popupShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                        side:  BorderSide(
                            color:ColorData.purpleColor
                        )
                    ),
                    items:  [
                      ...cubit.vendorList.map((e) => e.name??'')
                    ],
                    onChanged: (value){
                      vendorId = (cubit.vendorList.firstWhere((element) => element.name == value).id??-1).toString();
                      print(vendorId);
                    },
                  ),

                  SizedBox(height: SizeData.s20,),


                  Text('Payment Method',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.037,
                    fontWeight: FontWeightStyles.semiBold,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  DropdownCustom(
                      color: ColorData.whiteColor,
                      value: paymentMethod,
                      items: [
                        ...paymentMethodList.map((e){
                          return DropdownMenuItem(
                              value: e,
                              child: Text(e,)
                          );}),
                      ],
                      onChanged: (val){
                        paymentMethod = val.toString();
                        setState(() {});
                      }

                  ),

                  SizedBox(height: SizeData.s20,),
                  ...cubit.productBill.map((e){
                    return Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: (){
                              buildAddProductBillSheet(
                                context: context,
                                image: e.productImg??'',
                                nameAr: e.nameAr??'',
                                nameEn: e.nameEn??'',
                                unitCost: e.unitCost,
                                inQty: e.inQty,
                                isAdd: false,
                                id: e.id??0,
                              );
                            },
                            child: CardProductBillCustom(
                              nameEn: e.nameEn??'',
                              nameAr: e.nameAr??'',
                              image: e.productImg??'',
                              inQty: e.inQty,
                              unitCost: e.unitCost,
                            ),
                          ),
                        ),
                        SizedBox(width: SizeData.s10,),
                        InkWell(
                          onTap: (){
                            showDialog(context: context,
                                barrierDismissible: false,
                                builder: (context){
                                  return Dialogs.showDefaultDialog(
                                      title: 'Delete',
                                      context: context,
                                      subTitle: 'Delete Product ',
                                      fun: (){
                                        cubit.deleteItemBillProduct(id: e.id??-1);
                                        Navigator.pop(context);
                                      });
                                });
                          },
                          child: Icon(IconlyLight.delete,
                            color: ColorData.primaryColor,
                            size: Unit(context).getWidthSize*0.1,),
                        ),
                      ],
                    );
                  }),

                  SizedBox(height: SizeData.s20,),

                  Text('Total Amount ${cubit.totalPriceProductBill.toStringAsFixed(2)}',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.04,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),

                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddBillState || state is LeadingEditBillState)?
                  Container():MainButtonCustom(text:'Add Products',
                      fct: (){
                       GoRouter.of(context).push(AppRouter.kSearchProductBillView,extra: false);
                      }),

                  SizedBox(height: SizeData.s20,),

                  (state is LeadingAddBillState || state is LeadingEditBillState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text:widget.isEdit ? 'Update Bill': 'Add Bill',
                      fct: (){
                        if(kForm.currentState!.validate() ){
                          if(vendorId == null || cubit.productBill.isEmpty){
                            showErrorToast(context: context,msg: 'Please select Vendor and products');
                          }else{
                            if( widget.isEdit){
                              if((vendorId??'-1') != '-1'){
                                cubit.editBill(
                                    paymentMethod: paymentMethod!,
                                    vendorId: int.tryParse(vendorId!)??-1,
                                    idBill: widget.detailsBillModel.id.toString()
                                );
                              }else{
                                showErrorToast(context: context,msg: 'Choose Vendor');
                              }

                            }else{
                              cubit.addBill(
                                paymentMethod: paymentMethod!,
                                vendorId: int.tryParse(vendorId!)??-1,
                              );
                            }
                          }
                        }
                      }),
                  SizedBox(height: SizeData.s20,),
                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessAddBillState){
            showDialog(context: context,
                barrierDismissible: false,
                builder: (context){
              return AlertDialog(
                contentPadding: EdgeInsets.all(SizeData.s20),
                insetPadding: EdgeInsets.all(SizeData.s20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(SizeData.s20),
                ),
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Success Create Bill',style: Styles.textStyle16.copyWith(
                      fontSize: Unit(context).getWidthSize*0.04,
                      color: ColorData.blackColor,
                      //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                    ),),
                    SizedBox(height: SizeData.s15,),
                    MainButtonCustom(text: 'Cancel',fct: (){
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },)
                  ],
                ),

              );
                });
          }else if(state is SuccessEditBillState){
            Navigator.of(context).pop();
          }
          else if(state is ErrorAddBillState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is ErrorEditBillState){
            showErrorToast(context: context,msg: 'Error Update');
          }
        },
      ),
    );
  }
}
