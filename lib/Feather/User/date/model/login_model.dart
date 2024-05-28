
class LoginModel{
  bool ? success;
  int ? code;
  String ? msg;
  String ? token;

  LoginModel({this.success, this.msg, this.token, this.code});

  factory LoginModel.jsonData(data){
    return LoginModel(
      code: data['code'],
      msg: data['msg'],
      token: data['token'],
      success: data['success'],
    );
  }
}
