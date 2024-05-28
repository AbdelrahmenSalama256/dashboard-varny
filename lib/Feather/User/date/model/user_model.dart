
class UserModel{
  bool ? success;
  int ? code;
  String ? msg;
  UserDateModel ? userDateModel;

  UserModel({this.msg, this.success, this.code, this.userDateModel});

  factory UserModel.jsonData(data){
    return UserModel(
        code: data['code'],
        msg: data['msg'],
        success: data['success'],
        userDateModel: data['data']['user'] != null ? UserDateModel.jsonData(data['data']['user']): null
    );
  }
}

class UserDateModel{
int ? id;
String ? name;
String ? email;
String ? address;
String ? longitude;
String ? latitude;
String ? phone;
String ? imageUrl;
String ? emailVerifiedAt;
int ? roleId;
String ? createdAt;
String ? updatedAt;
RoleModel ? roleModel;

UserDateModel(
    {this.roleModel, this.id, this.updatedAt, this.createdAt, this.email, this.name, this.phone, this.emailVerifiedAt, this.address, this.imageUrl, this.latitude, this.longitude, this.roleId});

factory UserDateModel.jsonData(data){
  return UserDateModel(
    id: data['id'],
    createdAt: data['created_at'],
    updatedAt: data['updated_at'],
    name: data['name'],
    longitude: data['longitude'],
    latitude: data['latitude'],
    imageUrl: data['image_url'],
    address: data['address'],
    emailVerifiedAt: data['email_verified_at'],
    phone: data['phone'],
    email: data['email'],
    roleId: data['role_id'],
    roleModel: data['role'] !=null ? RoleModel.jsonData(data['role']) : null,
  );
}
}

class RoleModel{
  int ? id;
  String ? name;
  String ? createdAt;
  String ? updatedAt;

  RoleModel({this.createdAt, this.updatedAt, this.id, this.name});

  factory RoleModel.jsonData(data){
    return RoleModel(
      id: data['id'],
      createdAt: data['created_at'],
      updatedAt: data['updated_at'],
      name: data['name'],
    );
  }
}
