
import 'package:dasboard_varny/Core/api/constant_api.dart';
import 'package:dasboard_varny/Core/api/http_services.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/bill_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/cash_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/customers_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/inventory_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/order_model.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/vendor_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';

class AccountsRepository{

  static Future<List<VendorModel>> getVendors({required String token}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/vendors',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    List<VendorModel> vendorsList=[];
    for(int i=0; i < data['data'].length; i++){
      vendorsList.add(VendorModel.jsonData(data['data'][i]));
    }
    return vendorsList;
  }

  static Future<List<VendorModel>> getSearchVendors({required String token , required Map<String , dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/vendors/search',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    List<VendorModel> vendorsList=[];
    for(int i=0; i < data['data'].length; i++){
      vendorsList.add(VendorModel.jsonData(data['data'][i]));
    }
    return vendorsList;
  }

  static Future addVendors({required String token , required Map<String , dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/vendors',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future editVendors({required String idVendor ,required String token,required Map<String , dynamic > body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/vendors/$idVendor',);
    Map<String, dynamic> data = await ApiService.patch(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteVendors({required String idVendor ,required String token}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/vendors/$idVendor',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //---------------------REPORT----------------------------------

  static Future<MainInventoryModel> getInventoryReports({required String token ,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/inventory',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },);
    MainInventoryModel mainInventoryModel = MainInventoryModel.jsonData(data);
    return mainInventoryModel;
  }

  static Future<MainInventoryModel> getSearchInventoryReports({required String token ,required Map<String , dynamic > body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/search_inventory',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },body: body);
    MainInventoryModel mainInventoryModel = MainInventoryModel.jsonData(data);
    return mainInventoryModel;
  }

  static Future getPdfInventory({required String token,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/inventory/generate-pdf',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },);
    return data;
  }

  static Future<List<InventoryModel>> getStockReports({required String token ,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/stock',);
    dynamic data = await ApiService.get(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },);
    List<InventoryModel> inventoryList=[];
    for(int i=0; i < data.length; i++){
      inventoryList.add(InventoryModel.jsonData(data[i]));
    }
    return inventoryList;
  }

  static Future<List<CustomersModel>> getCustomerReports({required String token ,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/customers',);
    dynamic data = await ApiService.get(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },);
    List<CustomersModel> customerList=[];
    for(int i=0; i < data.length; i++){
      customerList.add(CustomersModel.jsonData(data[i]));
    }
    return customerList;
  }

  static Future<List<InventoryModel>> getSalesReports({required String token ,required Map<String, dynamic> queryParams}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/sales',);
    dynamic data = await ApiService.get(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },
    queryParams: queryParams);
    print(queryParams);
    List<InventoryModel> salesList=[];
    for(int i=0; i < data['productItem'].length; i++){
      salesList.add(InventoryModel.jsonData(data['productItem'][i]));
    }
    return salesList;
  }

  static Future getPdfSales({required String token,required Map<String, dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/sales/generate-pdf',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },body: body);
    return data;
  }

  static Future<List<InventoryModel>> getSearchSalesReports({required String token ,required Map<String , dynamic > body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/search_sales',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    List<InventoryModel> salesList=[];
    for(int i=0; i < data['productItems'].length; i++){
      salesList.add(InventoryModel.jsonData(data['productItems'][i]));
    }
    print(salesList.toString());
    return salesList;
  }

  static Future<CashModel> getCashReports({required String token ,required Map<String, dynamic> queryParams}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}reports/cashmovment',);
    dynamic data = await ApiService.get(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },
        queryParams: queryParams);
    CashModel cashModel= CashModel.jsonDate(data);
    return cashModel;
  }

//---------------------BILLS----------------------------------

  static Future<List<DetailsBillModel>> getBills({required String token ,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/get_bills',);
    dynamic data = await ApiService.get(uri: uri,
      headers: {
        'Authorization':'Bearer $token',
      },);
    List<DetailsBillModel> billList=[];
    for(int i=0; i < data['data'].length; i++){
      billList.add(DetailsBillModel.jsonData(data['data'][i]));
    }
    return billList;
  }

  static Future addBill({required String token , required Map<String , dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/bills',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    print(data);
    return data;
  }

  static Future editBill({required String token , required Map<String , dynamic> body,required String id}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/bills/$id',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    print(data);
    return data;
  }

  static Future<List<ProductModel>> getProductsBill({required String token , required Map<String , dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}product/searchdashboard',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    List<ProductModel> productList=[];
    for(int i=0; i < data['data']['products'].length; i++){
      productList.add(ProductModel.jsonData(data['data']['products'][i]));
    }
    return productList;
  }

//--------------------ORDER---------------------------

  static Future<List<OrderModel>> getOrders({required String token ,}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin_get_orders',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    List<OrderModel> orderList=[];
    for(int i=0; i < data['orders'].length; i++){
      orderList.add(OrderModel.jsonData(data['orders'][i]));
    }
    return orderList;
  }

  static Future getPdfOrder({required String token ,required String idOrder}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/orders/generate-pdf/$idOrder',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future changeStatusOrder({required String token ,required String idOrder,required Map<String,dynamic> body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}update_status_order/$idOrder',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteOrders({required String token ,required String idOrder}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}Admin/$idOrder/deleteorder',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }


}