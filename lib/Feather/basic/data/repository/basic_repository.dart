
import 'package:dasboard_varny/Core/api/constant_api.dart';
import 'package:dasboard_varny/Core/api/http_services.dart';
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Feather/basic/data/model/banner_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/brand_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';

class BasicRepository{


  //--------------BANNER------------------

  static Future<List<BannerModel>> getBanner() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/ads',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<BannerModel> banner=[];
    for(int i=0; i < data['data']['ads'].length; i++){
      banner.add(BannerModel.jsonData(data['data']['ads'][i]));
    }
    return banner;
  }

  static Future deleteBanner({required String idBanner}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/ads/$idBanner',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //--------------BRAND------------------

  static Future<List<BrandModel>> getBrands() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}brands',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<BrandModel> brandList=[];
    for(int i=0; i < data['data'].length; i++){
      brandList.add(BrandModel.jsonData(data['data'][i]));
    }
    return brandList;
  }

  static Future deleteBrand({required String idBrand ,}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}brands/$idBrand',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //--------------CATEGORY------------------

  static Future<List<DateCategoryModel>> getCategory() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<DateCategoryModel> categoryList=[];
    for(int i=0; i < data['data'].length; i++){
      categoryList.add(DateCategoryModel.jsonData(data['data'][i]));
    }
    return categoryList;
  }

  static Future deleteCategory({required String idCategory ,}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories/$idCategory',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //--------------SUBCATEGORY------------------

  static Future<List<DateCategoryModel>> getSubCategory() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}sub-categories',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<DateCategoryModel> categoryList=[];
    for(int i=0; i < data['data'].length; i++){
      categoryList.add(DateCategoryModel.jsonData(data['data'][i]));
    }
    return categoryList;
  }

  static Future<List<DateCategoryModel>> getSubCategoryByCategory({required String categoryId}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories/$categoryId/subcategories',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<DateCategoryModel> subCategories=[];
    for(int i=0; i < data['data']['subcategories'].length; i++){
      subCategories.add(DateCategoryModel.jsonData(data['data']['subcategories'][i]));
    }
    return subCategories;
  }

  static Future deleteSubCategory({required String idCategory ,}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}sub-categories/$idCategory',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //--------------PRODUCT------------------

  static Future<List<ProductModel>> getProduct() async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/getproducts/bill',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,
    headers: {
      'Authorization':'Bearer $token',
    });
    List<ProductModel> productList=[];
    for(int i=0; i < data['data'].length; i++){
      productList.add(ProductModel.jsonData(data['data'][i]));
    }
    return productList;
  }

  static Future<List<ProductModel>> getBestOfferProduct({required String page}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}products/best-offers/$page',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<ProductModel> products=[];
    for(int i=0; i < data['data'].length; i++){
      products.add(ProductModel.jsonData(data['data'][i]));
    }
    return products;
  }

  static Future deleteProduct({required String idProduct ,}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}products/$idProduct',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future<List<ProductModel>> getProductByCategory({required String categoryId}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories/$categoryId/products',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<ProductModel> products=[];
    for(int i=0; i < data['data']['products'].length; i++){
      products.add(ProductModel.jsonData(data['data']['products'][i]));
    }
    return products;
  }

  static Future<List<ProductModel>> getProductBySubCategory({required String categoryId}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}subcategories/$categoryId/products',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<ProductModel> products=[];
    for(int i=0; i < data['data']['products'].length; i++){
      products.add(ProductModel.jsonData(data['data']['products'][i]));
    }
    return products;
  }

  static Future<List<ProductModel>> getSearchProduct({required String textSearch}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}product/searchdashboard',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        body: {
          'product_name':textSearch,
        },headers: {
          'Authorization':'Bearer $token',
        });
    List<ProductModel> products=[];
    for(int i=0; i < data['data']['products'].length; i++){
      products.add(ProductModel.jsonData(data['data']['products'][i]));
    }
    return products;
  }

  static Future<List<ProductModel>> getNewArrivalProduct() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/newarrival/view-products',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<ProductModel> products=[];
    for(int i=0; i < data['data'].length; i++){
      products.add(ProductModel.jsonData(data['data'][i]));
    }
    return products;
  }

  static Future deleteNewArrivalProduct({required String idProduct ,}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/new-arrival/$idProduct',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future<List<ProductModel>> getTrendingNowProduct() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/trendingnew/view-products',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<ProductModel> products=[];
    for(int i=0; i < data['data'].length; i++){
      products.add(ProductModel.jsonData(data['data'][i]));
    }
    return products;
  }

  static Future deleteTrendingNowProduct({required String idProduct }) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/trendingnew/$idProduct',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future addProductsInTrendingNow({required Map<String,dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/trendingnew/add',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future addProductsInNewArrival({required Map<String,dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/newarrival/add',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }




}