class MainInventoryModel{
  double ? totalAmountSum;
  double ? totalPriceSum;
  List<InventoryModel>? inventoryList;

  MainInventoryModel({this.inventoryList, this.totalAmountSum,this.totalPriceSum});

  factory MainInventoryModel.jsonData(data){

    var inventoryList = data['products']!=null?data['products'] as List:[];
    List<InventoryModel> inventories = inventoryList.map((tagJson) => InventoryModel.jsonData(tagJson)).toList();


    return MainInventoryModel(
      inventoryList:  data['products']!=null? inventories :null,
      totalAmountSum: double.tryParse(data['total_amount_sum'].toString()),
      totalPriceSum: double.tryParse(data['total_price_sum'].toString()),
    );
  }
}

class InventoryModel{
  int ? id;
  String ? nameEn;
  String ? nameAr;
  String ? barCode;
  String ? unitCost;
  int ? inQty;
  int ? outQty;
  int ? stocks;
  String ? totalAmount;
  String ? totalPrice;
  String ? averagePrice;
  String ? totalQuantity;
  double ? totalPriceOfOutQuantity;

  InventoryModel(
      {this.id, this.nameAr, this.nameEn, this.unitCost, this.outQty, this.inQty, this.barCode, this.stocks, this.totalAmount,this.totalPriceOfOutQuantity,this.totalPrice,this.averagePrice,this.totalQuantity,});

  factory InventoryModel.jsonData(data){
    return InventoryModel(
      id: data['id'],
      barCode: data['bar_code'],
      inQty: data['inQty'],
      outQty: data['outQty'],
      stocks: data['stocks'],
      unitCost: data['unit_cost'],
      nameAr: data['name_ar'],
      nameEn: data['name_en'],
      totalAmount: data['total_amount'],
      totalQuantity: data['total_quantity'],
      averagePrice: data['average_price'],
      totalPrice: data['total_price'],
      totalPriceOfOutQuantity: double.tryParse(data['total_price_of_out_quantity'].toString()),
    );
  }
}
