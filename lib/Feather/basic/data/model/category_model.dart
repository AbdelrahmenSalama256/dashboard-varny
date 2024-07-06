
class CategoryModel{
  bool ? success;
  int ? code;
  String ? msg;
  List<DateCategoryModel>? categories;

  CategoryModel({this.code, this.msg, this.success, this.categories});

  factory CategoryModel.jsonData(data){

    var categoryList = data['data']!=null?data['data'] as List:[];
    List<DateCategoryModel> categories = categoryList.map((tagJson) => DateCategoryModel.jsonData(tagJson)).toList();

    return CategoryModel(
      msg: data['msg'],
      code: data['code'],
      categories: data['data'] != null? categories : null,
      success: data['success'],
    );
  }
}

class DateCategoryModel{
  int ? id;
  String ? categoryNameEn;
  String ? categoryNameAr;
  String ? categoryImg;
  String ? deletedAt;
  String ? createdAt;
  String ? updatedAt;
  int ? parentId;
  ParentCategory ? parentCategory;
  int ? sortOrder;
  int ? sortNumberSub;

  DateCategoryModel(
      {this.id,
      this.createdAt,
      this.updatedAt,
      this.categoryImg,
      this.categoryNameAr,
      this.categoryNameEn,
      this.parentId, 
      this.parentCategory,
      this.sortOrder,
      this.sortNumberSub,
      this.deletedAt});

  factory DateCategoryModel.jsonData(data){
    return DateCategoryModel(
      id: data['id'],
      createdAt: data['created_at'],
      updatedAt: data['updated_at'],
      categoryImg: data['category_img'],
      categoryNameAr: data['category_name_ar'],
      categoryNameEn: data['category_name_en'],
      deletedAt: data['deleted_at'],
      parentId: data['parent_id'],
      sortOrder: data['sort_order'],
      sortNumberSub: data['sort_number'],
      parentCategory: data['parent_category']!=null ? ParentCategory.jsonData(data['parent_category']): null
    );
  }
}

class ParentCategory{
  String ? categoryNameEn;
  String ? categoryNameAr;
  String ? categoryImg;
  
  ParentCategory({this.categoryNameAr, this.categoryNameEn, this.categoryImg});

  factory ParentCategory.jsonData(data){
    return ParentCategory(
      categoryImg: data['category_img'],
      categoryNameAr: data['category_name_ar'],
      categoryNameEn: data['category_name_en'],
    );
  }

}
