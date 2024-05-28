
class ErrorModel{
  bool ? success;
  int ? code;
  String ? msg;
  DateErrorModel ? dateErrorModel;

  ErrorModel({this.dateErrorModel, this.success, this.msg, this.code});

  factory ErrorModel.jsonData(data){
    return ErrorModel(
      code: data['code'],
      msg: data['msg'],
      success: data['success'],
      dateErrorModel: data['error']!=null ? DateErrorModel.jsonData(data['error']): null ,
    );
  }
}

class DateErrorModel{
  String ? message;
  List ? errors;

  DateErrorModel({this.message,this.errors});

  factory DateErrorModel.jsonData(date){
    return DateErrorModel(
      message: date['message'],
      errors: date['errors'],
    );
  }
}