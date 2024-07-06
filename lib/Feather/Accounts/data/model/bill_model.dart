
import 'package:dasboard_varny/Feather/Accounts/data/model/vendor_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';

class BillModel{
  bool ? success;
  int ? code;
  String ? msg;
  List<DetailsBillModel> ? bills;
  double ? totalSumPrice;

  BillModel({this.msg, this.bills, this.code, this.success , this.totalSumPrice});

  factory BillModel.json(data){

    var billList = data['data']!=null?data['data'] as List:[];
    List<DetailsBillModel> bills = billList.map((tagJson) => DetailsBillModel.jsonData(tagJson)).toList();

    return BillModel(
        code: data['code'],
        msg: data['msg'],
        success: data['success'],
        totalSumPrice: double.tryParse(data['total_sum_price'].toString()),
        bills: data['data']!=null ? bills : null ,

    );
  }

}

class DetailsBillModel{
  int ? id;
  int ? vendorId;
  String ? paymentMethod;
  VendorModel ? vendorModel;
  List<ProductModel> ?  products;
  String ? createdAt;

  DetailsBillModel(
      {this.vendorModel, this.id, this.products, this.paymentMethod, this.vendorId,this.createdAt});

  factory DetailsBillModel.jsonData(data){

    var productList = data['products']!=null?data['products'] as List:[];
    List<ProductModel> products = productList.map((tagJson) => ProductModel.jsonData(tagJson)).toList();

    return DetailsBillModel(
      id: data['id'],
      paymentMethod: data['payment_method'],
      products: data['products']!=null ? products : null ,
      vendorId: data['vendor_id'],
      createdAt: data['created_at'],
      vendorModel: data['vendor']!=null ? VendorModel.jsonData(data['vendor']) : null
    );
  }
}

class ProductBill{
int ? id;
int ? inQty;
double ? unitCost;
String ? nameEn;
String ? nameAr;
String ? productImg;

ProductBill({this.id, this.inQty, this.unitCost,this.nameEn,this.nameAr,this.productImg});


factory ProductBill.jsonData(data){
  return ProductBill(
    id: data['id'],
    inQty: data['inQty'],
    nameAr: data['name_ar'],
    nameEn: data['name_en'],
    unitCost: double.tryParse(data['unit_cost'].toString()),
    productImg: data['product_img'],
  );
}

Map<String,dynamic> toJson(){
  final Map<String,dynamic> data={} ;
  data['product_id']=id;
  data['inQty']=inQty;
  data['unit_cost']=unitCost;
  return data;
}

}