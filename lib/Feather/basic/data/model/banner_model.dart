
class BannerModel{
  int ? id;
  String ? image;
  String ? createdAt;
  String ? updatedAt;

  BannerModel({this.id, this.image, this.createdAt, this.updatedAt});

  factory BannerModel.jsonData(data){
    return BannerModel(
      updatedAt: data['updated_at'],
      createdAt: data['created_at'],
      id: data['id'],
      image: data['image'],
    );
  }
}