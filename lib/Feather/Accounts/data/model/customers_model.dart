
class CustomersModel{
  int ? id;
  String ? name;
  String ? address;
  String ? phone;
  String ? registerDate;
  int ? orderCount;
  String ? lastOrderDate;

  CustomersModel(
      {this.id, this.name, this.address, this.phone, this.lastOrderDate, this.orderCount, this.registerDate});

  factory CustomersModel.jsonData(data){
    return CustomersModel(
      id: data['id'],
      name: data['name'],
      phone: data['phone'],
      address: data['address'],
      lastOrderDate: data['last_order_date'],
      orderCount: data['order_count'],
      registerDate: data['register_date'],
    );
  }

}
