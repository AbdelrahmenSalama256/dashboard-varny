
import 'package:dasboard_varny/Feather/basic/data/model/brand_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';

class ProductModel{
  int ? id;
  String ? nameEn;
  String ? nameAr;
  String ? descriptionEn;
  String ? descriptionAr;
  String ? barCode;
  int ? stocks;
  int ? inQty;
  int ? outQty;
  String ? discountStart;
  String ? discountEnd;
  String ? productImg;
  double ? discount;
  double ? price;
  double ? finalPrice;

  String ? unitCost;
  int ? categoryId;
  int ? brandId;
  String ? deletedAt;
  String ? createdAt;
  String ? updatedAt;
  int ? subCategoryId;
  String ? productImgUrl;
  DateCategoryModel ? category;
  DateCategoryModel ? subcategory;
  BrandModel ? brandModel;

  String ? name;
  double? totalPriceOfINQuantity;
  String ? image;

  ProductModel(
      {this.id,
      this.subCategoryId,
      this.categoryId,
      this.updatedAt,
      this.createdAt,
      this.price,
      this.barCode,
      this.brandId,
      this.deletedAt,
      this.descriptionAr,
      this.descriptionEn,
      this.discount,
      this.discountEnd,
      this.discountStart,
      this.finalPrice,
      this.inQty,
      this.nameAr,
      this.brandModel,
      this.category,
      this.productImgUrl,
      this.subcategory,
      this.nameEn,
      this.outQty,
      this.productImg,
      this.stocks,
      this.name,
      this.image,
      this.totalPriceOfINQuantity,
      this.unitCost});

  factory ProductModel.jsonData(data){
    return ProductModel(
      categoryId: data['category_id'],
      deletedAt: data['deleted_at'],
      updatedAt: data['updated_at'],
      createdAt: data['created_at'],
      id: data['id'],
      barCode: data['bar_code'],
      brandId: data['brand_id'],
      descriptionAr: data['description_ar'],
      descriptionEn: data['description_en'],
      discount: data['discount']!=null ? double.tryParse(data['discount'].toString()):null,
      price: data['price']!=null ? double.tryParse(data['price'].toString()):null,
      finalPrice: data['final_price']!=null ? double.tryParse(data['final_price'].toString()):null,
      discountEnd: data['discount_end'],
      discountStart: data['discount_start'],
      inQty: data['inQty'],
      nameAr: data['name_ar'],
      nameEn: data['name_en'],
      outQty: data['outQty'],
      productImg: data['product_img'],
      stocks: data['stocks'],
      subCategoryId: data['sub_category_id'],
      unitCost: data['unit_cost'],
      name: data['name'],
      image: data['image'],
      totalPriceOfINQuantity: data['Total Price of IN Quantity']!=null? double.parse(data['Total Price of IN Quantity'].toString()):null,
      productImgUrl: data['product_img_url'],
      subcategory: data['sub_category'] !=null ? DateCategoryModel.jsonData(data['sub_category']) :null,
      category: data['category'] !=null ? DateCategoryModel.jsonData(data['category']): null,
      brandModel: data['brand'] !=null ? BrandModel.jsonData(data['brand']): null,
    );
  }
}