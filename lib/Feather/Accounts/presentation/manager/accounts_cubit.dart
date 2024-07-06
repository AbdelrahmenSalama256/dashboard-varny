
import 'dart:io';
import 'dart:typed_data';

import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/cash_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/customers_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/inventory_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/order_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/vendor_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/repository/accounts_repository.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';


class  AccountsCubit extends Cubit<AccountsState> {

  AccountsCubit() : super(AccountsInitialState());

  static AccountsCubit get(context) => BlocProvider.of(context);

  List<VendorModel> vendorList=[];
  void getVendors(){
    emit(LeadingGetVendorState());
    vendorList=[];
    AccountsRepository.getVendors().
    then((value){
      vendorList = value;
      emit(SuccessGetVendorState());
      debugPrint('Success Get Vendor');
    }).onError((error, stackTrace){
      debugPrint('Error Get Vendor ${error.toString()}');
      emit(ErrorGetVendorState());
    });
  }
  void getSearchVendors({required String text}){
    emit(LeadingGetVendorState());
    vendorList=[];
    Map<String, dynamic> body={
      'query':text
    };
    AccountsRepository.getSearchVendors(body: body).
    then((value){
      vendorList = value;
      emit(SuccessGetVendorState());
      debugPrint('Success Get Vendor');
    }).onError((error, stackTrace){
      debugPrint('Error Get Vendor ${error.toString()}');
      emit(ErrorGetVendorState());
    });
  }

  void addVendor({required String name,required String contactPerson,required String phoneNumber}){
    emit(LeadingAddVendorState());
    Map<String , String > body = {
      'name':name,
      'contact_person':contactPerson,
      'phone_number':phoneNumber,
    };
    AccountsRepository.addVendors(body:body).
    then((value){
      if(value['success']??false){
        emit(SuccessAddVendorState());
        debugPrint('Success Add Vendor');
        getVendors();
      }else{
        debugPrint('Error Add Vendor');
        emit(ErrorAddVendorState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Vendor ${error.toString()}');
      emit(ErrorAddVendorState());
    });
  }

  void editVendor({required String name,required String contactPerson,required String phoneNumber,required String idVendor}){
    emit(LeadingEditVendorState());
    Map<String , String > body = {
      'name':name,
      'contact_person':contactPerson,
      'phone_number':phoneNumber,
    };
    AccountsRepository.editVendors(body:body , idVendor: idVendor).
    then((value){
      if(value['success']??false){
        emit(SuccessAddVendorState());
        debugPrint('Success Edit Vendor');
        getVendors();
      }else{
        debugPrint('Error Edit Vendor');
        emit(ErrorEditVendorState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Vendor ${error.toString()}');
      emit(ErrorEditVendorState());
    });
  }

  void deleteVendor({required String id,}){
    emit(LeadingDeleteVendorState());
   AccountsRepository.deleteVendors(idVendor:id,).
    then((value){
      if(value['success']??false){
        emit(SuccessDeleteVendorState());
        debugPrint('Success Delete Vendor');
        getVendors();
      }else{
        debugPrint('Error Delete Vendor');
        emit(ErrorDeleteVendorState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Vendor ${error.toString()}');
      emit(ErrorDeleteVendorState());
    });
  }

  //-----------------------REPORTS---------------------------

  MainInventoryModel? inventoryModel;
  
  void getInventoryReports(){
    emit(LeadingGetInventoryReportsState());
    inventoryModel=null;
    AccountsRepository.getInventoryReports().
    then((value){
      inventoryModel = value;
      emit(SuccessGetInventoryReportsState());
      debugPrint('Success Get Inventory Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Inventory Reports ${error.toString()}');
      emit(ErrorGetInventoryReportsState());
    });
  }

  void getSearchInventoryReports({required String search}){
    emit(LeadingGetInventoryReportsState());
    inventoryModel=null;
    Map<String,dynamic > body ={
      'search':search
    };
   AccountsRepository.getSearchInventoryReports(body: body).
    then((value){
      inventoryModel = value;
      emit(SuccessGetInventoryReportsState());
      debugPrint('Success Get Search Inventory Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Search Inventory Reports ${error.toString()}');
      emit(ErrorGetInventoryReportsState());
    });
  }

  void getPdfInventoryReports(){
    emit(LeadingGetPdfInventoryState());
    pdfPath = null;
    AccountsRepository.getPdfInventory().
    then((value){
      if(value['success']??false){
        getPdfBytesFromUrl('${ConstantData.pathReportPdf}${value['pdf_path']}').then((value){
          storePdfBytesToFile(bytes: value, name: 'InventoryVarny');
        });
        emit(SuccessGetPdfInventoryState());
        debugPrint('Success Get Pdf Inventory Reports');
      }else{
        debugPrint('Error Get Pdf Inventory Reports');
        emit(ErrorGetPdfInventoryState());
      }

    }).onError((error, stackTrace){
      debugPrint('Error Get Pdf Inventory Reports ${error.toString()}');
      emit(ErrorGetPdfInventoryState());
    });
  }

  List<InventoryModel> stockList=[];
  void getStockReports(){
    emit(LeadingGetInventoryReportsState());
    stockList=[];
    AccountsRepository.getStockReports().
    then((value){
      stockList = value;
      emit(SuccessGetInventoryReportsState());
      debugPrint('Success Get Stock Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Stock Reports ${error.toString()}');
      emit(ErrorGetInventoryReportsState());
    });
  }

  List<CustomersModel> customerList=[];
  void getCustomerReports(){
    emit(LeadingGetInventoryReportsState());
    customerList=[];
    AccountsRepository.getCustomerReports().
    then((value){
      customerList = value;
      emit(SuccessGetInventoryReportsState());
      debugPrint('Success Get Customer Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Customer Reports ${error.toString()}');
      emit(ErrorGetInventoryReportsState());
    });
  }

  bool isShowFilters=false;
  void changeShowFilters(bool val){
    isShowFilters = val;
    emit(AnyAccountsState());
  }

  bool isShowSearchSales=false;
  void changeShowSearchSales(){
    isShowSearchSales = !isShowSearchSales;
    emit(AnyAccountsState());
  }

  String filter='today';
  void clearFilter(){
    filter='today';
    emit(AnyAccountsState());
  }
  void changeFilter({required String newFilter}){
    filter=newFilter;
    emit(AnyAccountsState());
  }

  String? startDateFilter;
  void clearStartDateFilter(){
    startDateFilter=null;
    endDateFilter=null;
    filter='today';
    emit(AnyAccountsState());
  }
  void changeStartDateFilter({required DateTime date}){
    startDateFilter=DateFormat('yyyy-MM-dd').format(date);
    filter='custom';
    emit(AnyAccountsState());
  }

  String? endDateFilter;
  void clearEndDateFilter(){
    startDateFilter=null;
    endDateFilter=null;
    filter='today';
    emit(AnyAccountsState());
  }
  void changeEndDateFilter({required DateTime date}){
    endDateFilter=DateFormat('yyyy-MM-dd').format(date);
    filter='custom';
    emit(AnyAccountsState());
  }

  void clearAllFilter(){
    isShowFilters=false;
    isShowSearchSales=false;
    startDateFilter=null;
    endDateFilter=null;
    filter='today';
    emit(AnyAccountsState());
  }

  List<InventoryModel> salesList=[];
  void getSalesReports(){
    emit(LeadingGetSalesReportsState());
    salesList=[];
    pdfPath=null;
    Map<String,dynamic> queryParams={
      'filter':filter,
    };
    if(startDateFilter!=null){
      queryParams.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      queryParams.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getSalesReports(queryParams: queryParams).
    then((value){
      salesList = value;
      emit(SuccessGetSalesReportsState());
      debugPrint('Success Get Sales Reports');
      getPdfSalesReports();
    }).onError((error, stackTrace){
      debugPrint('Error Get Sales Reports ${error.toString()}');
      emit(ErrorGetSalesReportsState());
    });
  }

  double get totalSumSalesReport{
    double p=0;
    salesList.forEach((element) {
      p += double.parse(element.totalPrice??'0');
    });
    return p;
  }

  void getPdfSalesReports(){
    emit(LeadingGetPdfSalesState());
    pdfPath='';
    Map<String,dynamic> body={
      'filter':filter,
    };
    if(startDateFilter!=null){
      body.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      body.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getPdfSales(body: body).
    then((value){
      if(value['success']??false){
        getPdfBytesFromUrl('${ConstantData.pathReportPdf}${value['pdf_path']}').then((value){
          storePdfBytesToFile(bytes: value, name: 'SalesVarny');
        });
        emit(SuccessGetPdfSalesState());
        debugPrint('Success Get Pdf Sales Reports');
      }else{
        debugPrint('Error Get Pdf Sales Reports');
        emit(ErrorGetSalesReportsState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Get Pdf Sales Reports ${error.toString()}');
      emit(ErrorGetSalesReportsState());
    });
  }

  BillModel ? purchaseModel;
  void getPurchaseReports(){
    emit(LeadingGetPurchasesReportsState());
    purchaseModel = null;
    pdfPath=null;
    Map<String,dynamic> queryParams={
      'filter':filter,
    };
    if(startDateFilter!=null){
      queryParams.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      queryParams.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getPurchasesReports(queryParams: queryParams).
    then((value){
      purchaseModel = value;
      emit(SuccessGetPurchasesReportsState());
      debugPrint('Success Get Purchases Reports');
      getPdfPurchasesReports();
    }).onError((error, stackTrace){
      debugPrint('Error Get Purchases Reports ${error.toString()}');
      emit(ErrorGetPurchasesReportsState());
    });
  }

  void getPdfPurchasesReports(){
    emit(LeadingGetPdfPurchasesState());
    pdfPath = null;
    Map<String,dynamic> body={
      'filter':filter,
    };
    if(startDateFilter!=null){
      body.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      body.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getPdfPurchases(body: body).
    then((value){
      if(value['success']??false){
        getPdfBytesFromUrl('${ConstantData.pathReportPdf}${value['pdf_path']}').then((value){
          storePdfBytesToFile(bytes: value, name: 'PurchasesVarny');
        });
        emit(SuccessGetPdfPurchasesState());
        debugPrint('Success Get Pdf Purchases Reports');
      }else{
        debugPrint('Error Get Pdf Purchases Reports');
        emit(ErrorGetPurchasesReportsState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Get Pdf Purchases Reports ${error.toString()}');
      emit(ErrorGetPurchasesReportsState());
    });
  }

  void getSearchSalesReports({required String search}){
    emit(LeadingGetSalesReportsState());
    salesList=[];
    Map<String,dynamic> body={
      'filter':filter,
      'search':search
    };
    if(startDateFilter!=null){
      body.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      body.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getSearchSalesReports(body: body).
    then((value){
      salesList=value;
      emit(SuccessGetSalesReportsState());
      debugPrint('Success Get Search Sales Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Search Sales Reports ${error.toString()}');
      emit(ErrorGetSalesReportsState());
    });
  }

  CashModel ? cashModel;
  void getCashReports(){
    emit(LeadingGetCashReportsState());
    cashModel= null;
    Map<String,dynamic> queryParams={
      'filter':filter,
    };
    if(startDateFilter!=null){
      queryParams.addAll({
        'start_date':startDateFilter
      });
    }
    if(endDateFilter!=null){
      queryParams.addAll({
        'end_date':endDateFilter
      });
    }
    AccountsRepository.getCashReports(queryParams: queryParams).
    then((value){
      cashModel = value;
      emit(SuccessGetCashReportsState());
      debugPrint('Success Get Cash Reports');
    }).onError((error, stackTrace){
      debugPrint('Error Get Cash Reports ${error.toString()}');
      emit(ErrorGetCashReportsState());
    });
  }

  //--------------------BILLS--------------------------------

  List<DetailsBillModel> billList=[];
  void getBills(){
    emit(LeadingGetBillsState());
    billList=[];
    AccountsRepository.getBills().
    then((value){
      billList = value;
      emit(SuccessGetBillsState());
      debugPrint('Success Get Bills');
    }).onError((error, stackTrace){
      debugPrint('Error Get Bills ${error.toString()}');
      emit(ErrorGetBillsState());
    });
  }

  void deleteBill({required String id,}){
    emit(LeadingDeleteBillsState());
    AccountsRepository.deleteBill(idBill:id).
    then((value){
      if(value['success']??false){
        emit(SuccessDeleteBillsState());
        debugPrint('Success Delete Bills');
        getBills();
      }else{
        debugPrint('Error Delete Bills');
        emit(ErrorDeleteBillsState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Bills ${error.toString()}');
      emit(ErrorDeleteBillsState());
    });
  }

  List<ProductBill> productBill=[];

  void clearProduct(){
    productBill=[];
    emit(AnyAccountsState());
  }

  void addBillProduct({required int id, required String nameAr ,required String nameEn, required String image,required int inQty,required double unitCost}){
    productBill.add(ProductBill(
      id: id,
      nameAr: nameAr,
      nameEn: nameEn,
      unitCost: unitCost,
      inQty: inQty,
      productImg: image,
    ));
    emit(AnyAccountsState());
  }

  void deleteItemBillProduct({required int id}){
    if(productBill.any((element) => element.id == id)){
      int index = productBill.indexWhere((element) => element.id == id);
      productBill.removeAt(index);
    }
    emit(AnyAccountsState());
  }
  void editItemBillProduct({required int id , required String nameAr,required String nameEn , required String image,required int inQty,required double unitCost}){
    if(productBill.any((element) => element.id == id)){
      int index = productBill.indexWhere((element) => element.id == id);
      productBill.removeAt(index);
      productBill.add(ProductBill(
        id: id,
        nameAr: nameAr,
        nameEn: nameEn,
        unitCost: unitCost,
        inQty: inQty,
        productImg: image,
      ));
    }
    emit(AnyAccountsState());
  }

  void addBill({required int vendorId,required String paymentMethod}){
    emit(LeadingAddBillState());

    Map<String , dynamic > body = {
      'vendor_id':vendorId,
      'payment_method':"$paymentMethod",
      'products':productBill.map((e) => e.toJson()).toList(),
    };
    print('uuu$body');
    AccountsRepository.addBill(body:body).
    then((value){
      if(value['success']??false){
        String pdfLink = value['msg'].toString().split(':').last.trim();
        emit(SuccessAddBillState('https:$pdfLink'));
        debugPrint('Success Add Bill');
        getBills();
      }else{
        debugPrint('Error Add Bill');
        emit(ErrorAddBillState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Bill ${error.toString()}');
      emit(ErrorAddBillState());
    });
  }

  double get totalPriceProductBill{
    double d =0;
    productBill.forEach((element) {
      d += (element.inQty??0) * (element.unitCost??0);
    });
    return d;
  }

  void editBill({required int vendorId,required String paymentMethod , required String idBill}){
    emit(LeadingEditBillState());

    Map<String , dynamic > body = {
      'vendor_id':vendorId,
      'payment_method':"$paymentMethod",
      'products':productBill.map((e) => e.toJson()).toList(),
    };
    print('uuu$body');
    AccountsRepository.editBill(body:body,id: idBill).
    then((value){
      if(value['success']??false){
        emit(SuccessEditBillState());
        debugPrint('Success Edit Bill');
        getBills();
      }else{
        debugPrint('Error Edit Bill');
        emit(ErrorEditBillState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Bill ${error.toString()}');
      emit(ErrorEditBillState());
    });
  }

  bool searchWithBarCode=false;

  void ChangeSearchWithBarCode({required bool  val}){
      searchWithBarCode = val;
    emit(AnyAccountsState());
  }

  List<ProductModel> productBillList = [];
  void getProductsBill({String? search,}){
    emit(LeadingGetProductsBillState());
    productBillList = [];
    Map<String , dynamic > body = {};

    if(searchWithBarCode){
      body.addAll({
        'bar_code': search
      });
    }else{
      body.addAll({
        'product_name': search
      });
    }
    AccountsRepository.getProductsBill(body:body).
    then((value){
      productBillList = value;
      debugPrint('Success Get Products Bill}');
      emit(SuccessProductsBillState());

    }).onError((error, stackTrace){
      debugPrint('Error Get Products Bill ${error.toString()}');
      emit(ErrorProductsBillState());
    });
  }

//--------------------ORDER---------------------------

  List<OrderModel> orderList=[];
  void getOrders(){
    emit(LeadingGetOrdersState());
    orderList=[];
    AccountsRepository.getOrders().
    then((value){
      orderList = value.reversed.toList();
      emit(SuccessGetOrdersState());
      debugPrint('Success Get Orders');
    }).onError((error, stackTrace){
      debugPrint('Error Get Orders ${error.toString()}');
      emit(ErrorGetOrdersState());
    });
  }


  void getPdfOrders({required String idOrder}){
    emit(LeadingGetOrdersPdfState());
    pdfPath=null;
    AccountsRepository.getPdfOrder(idOrder: idOrder).
    then((value){
      if(value['success']??false){
        getPdfBytesFromUrl('${ConstantData.pathReportPdf}${value['pdf_path']}').then((value){
          storePdfBytesToFile(bytes: value, name: 'OrderVarny');
        });
        emit(SuccessGetOrdersPdfState());
        debugPrint('Success Get Pdf Orders');
      }else{
        debugPrint('Error Get Pdf Orders');
        emit(ErrorGetOrdersPdfState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Get Pdf Orders ${error.toString()}');
      emit(ErrorGetOrdersPdfState());
    });
  }

  void changeStatusOrders({required String idOrder,required String status}){
    emit(LeadingChangeStatusOrdersState());
    Map<String,dynamic> body={
      'status':status,
    };
    AccountsRepository.changeStatusOrder(idOrder: idOrder,body: body).
    then((value){
      if(value['success']??false){
        emit(SuccessChangeStatusOrderState());
        debugPrint('Success Change Status Orders');
        getOrders();
      }else{
        debugPrint('Error Change Status Orders');
        emit(ErrorChangeStatusOrderState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Change Status Orders ${error.toString()}');
      emit(ErrorChangeStatusOrderState());
    });
  }

  void deleteOrders({required String idOrder}){
    emit(LeadingDeleteOrdersState());
    AccountsRepository.deleteOrders(idOrder: idOrder).
    then((value){
      if(value['success']??false){
        emit(SuccessDeleteOrdersState());
        debugPrint('Success Delete Orders');
        getOrders();
      }else{
        debugPrint('Error Delete Orders');
        emit(ErrorDeleteOrdersState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Orders ${error.toString()}');
      emit(ErrorDeleteOrdersState());
    });
  }

  void editOrder({required String idOrder , required String note,required String address,required String longitude,required String latitude,required String phone }){
    emit(LeadingEditOrdersState());
    List body=[];
    listProductsInOrder.forEach((element) {
      body.add({
        "product_id": element.productId,
        "quantity": element.quantity,
        "note": note,
        "address": address,
        "longitude": longitude,
        "latitude": "$latitude",
        "phone": int.parse(phone)
      });
    });

    print('tt$body');



    AccountsRepository.editOrders(idOrder: idOrder,body: body).
    then((value){
      if(value['success']??false){
        emit(SuccessEditOrdersState());
        debugPrint('Success Edit Orders');
        getOrders();
      }else{
        debugPrint('Filed Edit Orders');
        emit(FiledEditOrdersState(msg: value['msg']??''));
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Orders ${error.toString()}');
      emit(ErrorEditOrdersState());
    });
  }


  List<ProductOrderModel> listProductsInOrder=[];
  void selectProductsOrder(List<ProductOrderModel> proList) {
    listProductsInOrder = [];
    listProductsInOrder = proList;
    emit(AnyAccountsState());
  }

  void selectOnlyProductsOrder(ProductOrderModel product) {
    if(listProductsInOrder.any((element) => element.productId == product.productId)){
      listProductsInOrder.firstWhere((element) => element.productId == product.productId).quantity  = (listProductsInOrder.firstWhere((element) => element.productId == product.productId).quantity??0) + 1;
    }else{
      listProductsInOrder.add(product);
    }

    emit(AnyAccountsState());
  }

  void addProductsOrder({required bool isAdd , required int idProduct}){
    if(isAdd){
      listProductsInOrder.firstWhere((element) => element.productId == idProduct).quantity  = (listProductsInOrder.firstWhere((element) => element.productId == idProduct).quantity??0) + 1;
    }else{
      listProductsInOrder.firstWhere((element) => element.productId == idProduct).quantity  = (listProductsInOrder.firstWhere((element) => element.productId == idProduct).quantity??0) - 1;
      if((listProductsInOrder.firstWhere((element) => element.productId == idProduct).quantity??0) == 0){
        listProductsInOrder.removeWhere((element) => element.productId == idProduct);
      }
    }
    emit(AnyAccountsState());
  }

  double get TotalPriceProductOrders{
    double price=0;
    listProductsInOrder.forEach((element) {
      price += ((element.quantity??0)* (double.parse(element.unitCostPro??'0')));
    });
    return price;
}

  Future<Uint8List> getPdfBytesFromUrl(String pdfUrl) async {
    final response = await http.get(Uri.parse(pdfUrl));
    Uint8List bytes = response.bodyBytes;
    return bytes;
  }

  String? pdfPath;
  Future storePdfBytesToFile({required Uint8List bytes,required String name}) async {
    pdfPath=null;
    String filename = name;
    final dir = await getApplicationDocumentsDirectory();

    final file = File('${dir.path}/$filename.pdf');
    await file.writeAsBytes(bytes);
    pdfPath = file.path;
    emit(AnyAccountsState());
  }



}