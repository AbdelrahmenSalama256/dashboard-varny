
class TimeModel{
String ? openTime;
String ? closeTime;
int ? id;

TimeModel({this.id, this.closeTime, this.openTime});

factory TimeModel.jsonData(data){
  return TimeModel(
    id: data['id'],
    closeTime: data['close_time'],
    openTime: data['open_time'],
  );
}
}