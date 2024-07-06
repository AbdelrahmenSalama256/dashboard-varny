class MainOrderModel{
  bool ? success;
  List<OrderModel> ? orderList;

  MainOrderModel({this.success, this.orderList});

  factory MainOrderModel.jsonData(data){

    var ordersList = data['orders']!=null?data['orders'] as List:[];
    List<OrderModel> orders = ordersList.map((tagJson) => OrderModel.jsonData(tagJson)).toList();

    return MainOrderModel(
      orderList: data['orders']!=null ? orders : null,
      success: data['success']
    );
  }

}

class OrderModel{
  int ? orderGroupId;
  String ? customerName;
  String ? customerEmail;
  String ? customerPhone;
  String ? customerAddress;
  String ? customerAddressAdd;
  String ? paymentStatus;
  String ? status;
  String ? note;
  String ? longitude;
  String ? latitude;
  String ? createdAt;
  List<ProductOrderModel> ? productList;

  OrderModel(
      {this.latitude,
      this.createdAt,
      this.longitude,
      this.status,
      this.customerEmail,
      this.customerName,
      this.customerPhone,
      this.paymentStatus,
      this.productList,
      this.customerAddress,
      this.customerAddressAdd,
      this.note,
      this.orderGroupId});

  factory OrderModel.jsonData(data){

    var productsList = data['products']!=null?data['products'] as List:[];
    List<ProductOrderModel> products = productsList.map((tagJson) => ProductOrderModel.jsonData(tagJson)).toList();

    return OrderModel(
      longitude: data['longitude'],
      latitude: data['latitude'],
      createdAt: data['created_at'],
      customerEmail: data['customer_email'],
      customerName: data['customer_name'],
      customerPhone: data['customer_phone'],
      status: data['status'],
      note: data['note'],
      customerAddress: data['customer_address'],
      customerAddressAdd: data['customer_address_add'],
      orderGroupId: data['order_group_id'],
      paymentStatus: data['payment_status'],
      productList: data['products']!=null ? products : null,
    );
  }




}

class ProductOrderModel{
 int ? productId ;
 String ? productName;
 int ? quantity;
 String ? totalPrice;
 int ? orderId;
 String ? unitCostPro;

 ProductOrderModel(
     {this.quantity, this.totalPrice, this.productId, this.productName,this.orderId,this.unitCostPro});

 factory ProductOrderModel.jsonData(data){
   return ProductOrderModel(
     totalPrice: data['total_price'],
     quantity: data['quantity'],
     productId: data['product_id'],
     productName: data['product_name'],
     unitCostPro: data['unit_cost_pro'],
     orderId: data['order_id'],
   );
 }

}