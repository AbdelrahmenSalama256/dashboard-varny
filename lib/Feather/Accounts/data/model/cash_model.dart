
class CashModel{
  String ? netRevenue;
  String ? startDate;
  String ? endDate;

  CashModel({this.endDate, this.netRevenue, this.startDate});

  factory CashModel.jsonDate(date){
    return CashModel(
      endDate: date['end_date'],
      netRevenue: date['net_revenue'].toString(),
      startDate: date['start_date'],
    );
  }


}