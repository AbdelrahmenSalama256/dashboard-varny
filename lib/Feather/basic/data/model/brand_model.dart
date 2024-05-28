
class BrandModel{
  int ? id;
  String ? brandNameEn;
  String ? brandNameAr;
  String ? brandImg;
  String ? deletedAt;
  String ? createdAt;
  String ? updatedAt;

  BrandModel(
      {this.createdAt,
      this.id,
      this.updatedAt,
      this.deletedAt,
      this.brandImg,
      this.brandNameAr,
      this.brandNameEn});

  factory BrandModel.jsonData(data){
    return BrandModel(
      id: data['id'],
      createdAt: data['created_at'],
      updatedAt: data['updated_at'],
      deletedAt: data['deleted_at'],
      brandImg: data['brand_img'],
      brandNameAr: data['brand_name_ar'],
      brandNameEn: data['brand_name_en'],
    );
  }

}