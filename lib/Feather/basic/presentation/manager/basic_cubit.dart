
import 'dart:convert';
import 'dart:io';

import 'package:dasboard_varny/Core/api/constant_api.dart';
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Feather/basic/data/model/banner_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/brand_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/category_model.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/data/repository/basic_repository.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http ;


class BasicCubit extends Cubit<BasicState> {

  BasicCubit() : super(BasicInitialState());

  static BasicCubit get(context) => BlocProvider.of(context);


  //--------------BANNER------------------

  bool stateAddBanner=false;
  void changeStateAddBanner(){
    stateAddBanner=!stateAddBanner;
    emit(AnyBasicState());
  }

  File ? bannerImage;
  void selectBannerImage(File img){
    bannerImage= img;
    emit(AnyBasicState());
  }


  List<BannerModel> bannerList=[];
  void getBanner(){
      emit(LeadingGetBannerState());
      bannerList=[];
      BasicRepository.getBanner().then((value){
        bannerList= value;
        emit(SuccessGetBannerState());
        debugPrint('Success Get Banner');
      }).onError((error, stackTrace){
        debugPrint('Error Get Banner ${error.toString()}');
        emit(ErrorGetBannerState());
      });
  }

  void deleteBanner({required String idBanner}){
      emit(LeadingDeleteBannerState());
      String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
      BasicRepository.deleteBanner(idBanner: idBanner,token: token).then((value){
        if(value['success']??false){
          emit(SuccessDeleteBannerState());
          debugPrint('Success Delete Banner');
          getBanner();
        }else{
          emit(ErrorDeleteBannerState());
          debugPrint('Error Delete Banner');
        }

      }).onError((error, stackTrace){
        debugPrint('Error Delete Banner ${error.toString()}');
        emit(ErrorDeleteBannerState());
      });
  }


  void addBanner()async{
    emit(LeadingAddBannerState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/ads',),);
    request.headers.addAll(ConstantData.header);

    if(bannerImage!=null){
      request.files.add(http.MultipartFile('image',
          File(bannerImage!.path).readAsBytes().asStream(), File(bannerImage!.path).lengthSync(),
          filename: bannerImage!.path.split("/").last));
    }


    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessAddBannerState());
      bannerImage = null;
      stateAddBanner = false;
      getBanner();
      debugPrint('Success Add Banner');
    }else{
      try{
        emit(ErrorAddBannerState());
        debugPrint('Filed Add Banner');
      }catch(e){
        debugPrint('Error Add Banner');
        emit(ErrorAddBannerState());
      }
    }
  }

//--------------BRAND------------------

  List<BrandModel> brandList=[];
  void getBrand(){
    emit(LeadingGetBrandState());
    brandList=[];
    BasicRepository.getBrands().then((value){
      brandList= value;
      emit(SuccessGetBrandState());
      debugPrint('Success Get Brand');
    }).onError((error, stackTrace){
      debugPrint('Error Get Brand ${error.toString()}');
      emit(ErrorGetBrandState());
    });
  }

  void deleteBrand({required String idBanner}){
    emit(LeadingDeleteBrandState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteBrand(idBrand: idBanner,token: token).then((value){
      if(value['success']??false){
        emit(SuccessDeleteBrandState());
        debugPrint('Success Delete Brand');
        getBrand();
      }else{
        emit(ErrorDeleteBrandState());
        debugPrint('Error Delete Brand');
      }

    }).onError((error, stackTrace){
      debugPrint('Error Delete Brand ${error.toString()}');
      emit(ErrorDeleteBrandState());
    });
  }

  File ? brandImage;
  void selectBrandImage(File img){
    brandImage= img;
    emit(AnyBasicState());
  }

  void removeBrandImage(){
    brandImage= null;
    emit(AnyBasicState());
  }

  void addBrand({required String titleAr , required String titleEn})async{
    emit(LeadingAddBrandState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}brands',),);
    request.headers.addAll(ConstantData.header);

    if(brandImage!=null){
      request.files.add(http.MultipartFile('brand_img',
          File(brandImage!.path).readAsBytes().asStream(),
          File(brandImage!.path).lengthSync(),
          filename: brandImage!.path.split("/").last));
    }

    request.fields['brand_name_ar'] = titleAr;
    request.fields['brand_name_en'] = titleEn;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessAddBrandState());
      brandImage = null;
      getBrand();
      debugPrint('Success Add Brand');
    }else{
      try{
        emit(ErrorAddBrandState());
        debugPrint('Filed Add Brand');
      }catch(e){
        debugPrint('Error Add Brand');
        emit(ErrorAddBrandState());
      }
    }
  }

  void editBrand({required String titleAr , required String titleEn,required String idBrand})async{
    emit(LeadingEditBrandState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}brands/$idBrand',),);
    request.headers.addAll(ConstantData.header);

    if(brandImage!=null){
      request.files.add(http.MultipartFile('brand_img',
          File(brandImage!.path).readAsBytes().asStream(),
          File(brandImage!.path).lengthSync(),
          filename: brandImage!.path.split("/").last));
    }

    request.fields['brand_name_ar'] = titleAr;
    request.fields['brand_name_en'] = titleEn;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessEditBrandState());
      brandImage = null;
      getBrand();
      debugPrint('Success Edit Brand');
    }else{
      try{
        emit(ErrorEditBrandState());
        debugPrint('Filed Edit Brand');
      }catch(e){
        debugPrint('Error Edit Brand');
        emit(ErrorEditBrandState());
      }
    }
  }

//--------------CATEGORY------------------

  List<DateCategoryModel> categoryList=[];
  void getCategory(){
    emit(LeadingGetCategoryState());
    categoryList=[];
    BasicRepository.getCategory().then((value){
      categoryList= value;
      emit(SuccessGetCategoryState());
      debugPrint('Success Get Category');
    }).onError((error, stackTrace){
      debugPrint('Error Get Category ${error.toString()}');
      emit(ErrorGetCategoryState());
    });
  }

  void deleteCategory({required String idCategory}){
    emit(LeadingDeleteCategoryState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteCategory(idCategory: idCategory,token: token).then((value){
      if(value['success']??false){
        emit(SuccessDeleteCategoryState());
        debugPrint('Success Delete Category');
        getCategory();
      }else{
        emit(ErrorDeleteCategoryState());
        debugPrint('Error Delete Category');
      }

    }).onError((error, stackTrace){
      debugPrint('Error Delete Category ${error.toString()}');
      emit(ErrorDeleteCategoryState());
    });
  }

  File ? categoryImage;
  void selectCategoryImage(File img){
    categoryImage= img;
    emit(AnyBasicState());
  }

  void removeCategoryImage(){
    categoryImage= null;
    emit(AnyBasicState());
  }

  void addCategory({required String titleAr , required String titleEn})async{
    emit(LeadingAddCategoryState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories',),);
    request.headers.addAll(ConstantData.header);

    if(categoryImage!=null){
      request.files.add(http.MultipartFile('category_img',
          File(categoryImage!.path).readAsBytes().asStream(),
          File(categoryImage!.path).lengthSync(),
          filename: categoryImage!.path.split("/").last));
    }

    request.fields['category_name_ar'] = titleAr;
    request.fields['category_name_en'] = titleEn;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessAddCategoryState());
      categoryImage = null;
      getCategory();
      debugPrint('Success Add Category');
    }else{
      try{
        emit(ErrorAddCategoryState());
        debugPrint('Filed Add Category');
      }catch(e){
        debugPrint('Error Add Category');
        emit(ErrorAddCategoryState());
      }
    }
  }

  void editCategory({required String titleAr , required String titleEn,required String idCategory})async{
    emit(LeadingEditCategoryState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}categories/$idCategory',),);
    request.headers.addAll(ConstantData.header);

    if(categoryImage!=null){
      request.files.add(http.MultipartFile('category_img',
          File(categoryImage!.path).readAsBytes().asStream(),
          File(categoryImage!.path).lengthSync(),
          filename: categoryImage!.path.split("/").last));
    }

    request.fields['category_name_ar'] = titleAr;
    request.fields['category_name_en'] = titleEn;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessEditCategoryState());
      categoryImage = null;
      getCategory();
      debugPrint('Success Edit Category');
    }else{
      try{
        emit(ErrorEditCategoryState());
        debugPrint('Filed Edit Category');
      }catch(e){
        debugPrint('Error Edit Category');
        emit(ErrorEditCategoryState());
      }
    }
  }

//--------------SUBCATEGORY------------------

  List<DateCategoryModel> subcategoryList=[];
  void getSubCategory(){
    emit(LeadingGetSubCategoryState());
    subcategoryList=[];
    BasicRepository.getSubCategory().then((value){
      subcategoryList= value;
      emit(SuccessGetSubCategoryState());
      debugPrint('Success Get Sub Category');
    }).onError((error, stackTrace){
      debugPrint('Error Get Sub Category ${error.toString()}');
      emit(ErrorGetSubCategoryState());
    });
  }

  void getSubCategoryByCategory({required String categoryId}){
    emit(LeadingGetSubCategoryState());
    subcategoryList=[];
    BasicRepository.getSubCategoryByCategory(categoryId: categoryId).then((value){
      subcategoryList= value;
      emit(SuccessGetSubCategoryState());
      debugPrint('Success Get Sub Category');

    }).onError((error, stackTrace){
      debugPrint('Error Get Sub Category ${error.toString()}');
      emit(ErrorGetSubCategoryState());
    });
  }

  void deleteSubCategory({required String idSubCategory}){
    emit(LeadingDeleteSubCategoryState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteSubCategory(idCategory: idSubCategory,token: token).then((value){
      if(value['success']??false){
        emit(SuccessDeleteSubCategoryState());
        debugPrint('Success Delete Sub Category');
        getSubCategory();
      }else{
        emit(ErrorDeleteSubCategoryState());
        debugPrint('Error Delete Sub Category');
      }

    }).onError((error, stackTrace){
      debugPrint('Error Delete Sub Category ${error.toString()}');
      emit(ErrorDeleteSubCategoryState());
    });
  }

  File ? subcategoryImage;
  void selectSubCategoryImage(File img){
    subcategoryImage= img;
    emit(AnyBasicState());
  }

  void removeSubCategoryImage(){
    subcategoryImage= null;
    emit(AnyBasicState());
  }

  void addSubCategory({required String titleAr , required String titleEn , required int parentId})async{
    emit(LeadingAddSubCategoryState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}sub-categories',),);
    request.headers.addAll(ConstantData.header);

    if(subcategoryImage!=null){
      request.files.add(http.MultipartFile('category_img',
          File(subcategoryImage!.path).readAsBytes().asStream(),
          File(subcategoryImage!.path).lengthSync(),
          filename: subcategoryImage!.path.split("/").last));
    }

    request.fields['category_name_ar'] = titleAr;
    request.fields['category_name_en'] = titleEn;
    request.fields['parent_id'] = '$parentId';

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessAddSubCategoryState());
      subcategoryImage = null;
      getSubCategory();
      debugPrint('Success Add Sub Category');
    }else{
      try{
        emit(ErrorAddSubCategoryState());
        debugPrint('Filed Add Sub Category');
      }catch(e){
        debugPrint('Error Add Sub Category');
        emit(ErrorAddSubCategoryState());
      }
    }
  }

  void editSubCategory({required String titleAr , required String titleEn,required String idSubCategory , required int parentId})async{
    emit(LeadingEditSubCategoryState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}sub-categories/$idSubCategory',),);
    request.headers.addAll(ConstantData.header);

    if(subcategoryImage!=null){
      request.files.add(http.MultipartFile('category_img',
          File(subcategoryImage!.path).readAsBytes().asStream(),
          File(subcategoryImage!.path).lengthSync(),
          filename: subcategoryImage!.path.split("/").last));
    }

    request.fields['category_name_ar'] = titleAr;
    request.fields['category_name_en'] = titleEn;
    request.fields['parent_id'] = '$parentId';

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessEditSubCategoryState());
      subcategoryImage = null;
      getSubCategory();
      debugPrint('Success Edit Sub Category');
    }else{
      try{
        emit(ErrorEditSubCategoryState());
        debugPrint('Filed Edit Sub Category');
      }catch(e){
        debugPrint('Error Edit Sub Category');
        emit(ErrorEditSubCategoryState());
      }
    }
  }

  //--------------PRODUCT------------------

  List<ProductModel> productsList=[];
  void getProducts(){
    emit(LeadingGetProductsState());
    productsList=[];
    BasicRepository.getProduct().then((value){
      productsList= value;
      emit(SuccessGetProductsState());
      debugPrint('Success Get Products');
    }).onError((error, stackTrace){
      debugPrint('Error Get Products ${error.toString()}');
      emit(ErrorGetProductsState());
    });
  }


  List<ProductModel> bestOfferProducts=[];
  int pageBestOfferProducts=1;
  bool isLoadingBestOfferProducts=false;
  bool isCompleteBestOfferProducts=true;

  void getBestOfferProduct({required bool newResponse}){
    if(newResponse) {
      bestOfferProducts=[];
      pageBestOfferProducts=1;
      isLoadingBestOfferProducts=false;
      isCompleteBestOfferProducts=true;
      emit(LeadingGetBestOfferProductState());
    }
    else if(isCompleteBestOfferProducts){
      isLoadingBestOfferProducts=true;
      emit(LeadingPaginateGetBestOfferProductState());
    }

    if(isCompleteBestOfferProducts){
      BasicRepository.getBestOfferProduct(page: '$pageBestOfferProducts').
      then((value){
        if(value.isNotEmpty){
          bestOfferProducts.addAll(value);
          debugPrint('Success Get Best Offer Product');
          emit(SuccessGetBestOfferProductState());
        }
        else{
          isLoadingBestOfferProducts=false;
          isCompleteBestOfferProducts=false;
          emit(EmptyGetBestOfferProductState());
        }
      }).onError((error, stackTrace){
        debugPrint('Error Get Best Offer Product ${error.toString()}');
        emit(ErrorGetBestOfferProductState());
      });
    }
  }

  void deleteProduct({required String idProduct,required String pageName ,String? id}){
    emit(LeadingDeleteProductsState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteProduct(idProduct: idProduct,token: token).then((value){
      if(value['success']??false){
        emit(SuccessDeleteProductsState());
        debugPrint('Success Delete Product');

        if(pageName == 'AllProduct'){
          getProducts();
        }
        /*else if(pageName == 'BestOffer') {
          getBestOfferProduct(newResponse: true);
        }*/
        else if(pageName == 'ProductByCategory') {
          getProductByCategories(categoryId: id??'');
        }else if(pageName == 'ProductBySubCategory') {
          getProductBySubCategories(subCategoryId: id??'');
        }else if(pageName == 'SearchProducts') {
          getSearchProduct(textSearch: id??'');
        }
        else{
         // getTrendingNowProduct(newResponse: true);
        }
        }else{
        emit(ErrorDeleteProductsState());
        debugPrint('Error Delete Product');
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Product ${error.toString()}');
      emit(ErrorDeleteProductsState());
    });
  }

  List<ProductModel> productCategory=[];
  void getProductByCategories({required String categoryId}){
    emit(LeadingGetProductByCategoryState());
    productCategory=[];
    BasicRepository.getProductByCategory(categoryId: categoryId).then((value){
      productCategory= value;
      emit(SuccessGetProductByCategoryState());
      debugPrint('Success Get Product By Category');

    }).onError((error, stackTrace){
      debugPrint('Error Get Product By Category ${error.toString()}');
      emit(ErrorGetProductByCategoryState());
    });
  }

  void getProductBySubCategories({required String subCategoryId}){
    emit(LeadingGetProductBySubCategoryState());
    productCategory=[];
    BasicRepository.getProductBySubCategory(categoryId: subCategoryId).then((value){
      productCategory= value;
      emit(SuccessGetProductBySubCategoryState());
      debugPrint('Success Get Product By Sub Category');
    }).onError((error, stackTrace){
      debugPrint('Error Get Product By Sub Category ${error.toString()}');
      emit(ErrorGetProductBySubCategoryState());
    });
  }

  List<ProductModel> searchProducts=[];
  void getSearchProduct({required String textSearch}){
    emit(LeadingGetSearchProductState());
    searchProducts=[];
    BasicRepository.getSearchProduct(textSearch: textSearch).then((value){
      searchProducts= value;
      emit(SuccessGetSearchProductState());
      debugPrint('Success Get Search Product');
    }).onError((error, stackTrace){
      debugPrint('Error Get Search Product ${error.toString()}');
      emit(ErrorGetSearchProductState());
    });
  }


  File ? productImage;
  void selectProductImage(File img){
    productImage= img;
    emit(AnyBasicState());
  }

  void removeProductImage(){
    productImage= null;
    emit(AnyBasicState());
  }

  void addProduct({
    required String titleAr ,required String titleEn,required String stocks ,
    required String price,required String discount, required String unitCost ,
    required String discountStart,required String discountEnd, required String barCode ,
    required String idCategory,required String idBrand, required String idSubCategory,
    required String inQty,required String outQty, required String descriptionEn,
    required String descriptionAr})async{

    emit(LeadingAddProductsState());
    var request = http.MultipartRequest('POST',
      Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}products',),);
    request.headers.addAll({
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Authorization':'Bearer ${SharedPreferencesServices.getDate(key: ConstantData.kToken)??''}',
    });

    if(productImage!=null){
      request.files.add(http.MultipartFile('product_img',
          File(productImage!.path).readAsBytes().asStream(),
          File(productImage!.path).lengthSync(),
          filename: productImage!.path.split("/").last));
    }

    request.fields['name_ar'] = titleAr;
    request.fields['name_en'] = titleEn;
    request.fields['description_en'] = descriptionEn;
    request.fields['description_ar'] = descriptionAr;
    request.fields['price'] = price;
    request.fields['discount'] = discount;
    request.fields['unit_cost'] = unitCost;
    request.fields['discount_start'] = discountStart;
    request.fields['discount_end'] = discountEnd;
    request.fields['stocks'] = stocks;
    request.fields['category_id'] = idCategory;
    request.fields['sub_category_id'] = idSubCategory;
    request.fields['brand_id'] = idBrand;
    request.fields['bar_code'] = barCode;
    request.fields['inQty'] = inQty;
    request.fields['outQty'] = outQty;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);
    debugPrint(response.statusCode.toString());

    debugPrint(resData.toString());
    if(resData['success']??false){
      productImage = null;
      emit(SuccessAddProductsState());
      debugPrint('Success Add Products');
    }else{
      try{
        emit(FliedAddProductsState(err: resData['error']['message']??''));
        debugPrint('Filed Add Products');
      }catch(e){
        debugPrint('Error Add Products');
        emit(ErrorAddProductsState());
      }
    }
  }

  void editProduct({
    required String titleAr , required String titleEn,required String stocks ,
    required String price,required String discount, required String unitCost ,
    required String discountStart,required String discountEnd, required String barCode ,
    required String idCategory,required String idBrand, required String idSubCategory,
    required String inQty,required String outQty, required String descriptionEn,
    required String descriptionAr,required String idProduct , required String pageName ,String ? id})async{
    emit(LeadingEditProductsState());
    var request = http.MultipartRequest('POST', Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}products/$idProduct',),);
    request.headers.addAll({
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Authorization':'Bearer ${SharedPreferencesServices.getDate(key: ConstantData.kToken)??''}',
    });

    if(productImage!=null){
      request.files.add(http.MultipartFile('product_img',
          File(productImage!.path).readAsBytes().asStream(),
          File(productImage!.path).lengthSync(),
          filename: productImage!.path.split("/").last));
    }

    request.fields['name_ar'] = titleAr;
    request.fields['name_en'] = titleEn;
    request.fields['description_en'] = descriptionEn;
    request.fields['description_ar'] = descriptionAr;
    request.fields['price'] = price;
    request.fields['discount'] = discount;
    request.fields['unit_cost'] = unitCost;
    request.fields['discount_start'] = discountStart;
    request.fields['discount_end'] = discountEnd;
    request.fields['brand_id'] = idBrand;
    request.fields['stocks'] = stocks;
    request.fields['category_id'] = idCategory;
    request.fields['sub_category_id'] = idSubCategory;
    request.fields['bar_code'] = barCode;
    request.fields['inQty'] = inQty;
    request.fields['outQty'] = outQty;

    var res = await request.send();
    var response = await http.Response.fromStream(res);
    var resData = json.decode(response.body);

    debugPrint(request.fields.toString());
    debugPrint(response.body);

    debugPrint(resData.toString());
    if(resData['success']??false){
      emit(SuccessEditProductsState());
      productImage = null;
      if(pageName == 'AllProduct'){
        getProducts();
      }else if(pageName == 'BestOffer') {
        getBestOfferProduct(newResponse: true);
      }else if(pageName == 'ProductByCategory') {
        getProductByCategories(categoryId: id??'');
      }else if(pageName == 'ProductBySubCategory') {
        getProductBySubCategories(subCategoryId: id??'');
      }else if(pageName == 'SearchProducts') {
        getSearchProduct(textSearch: id??'');
      }else{
        //getTrendingNowProduct(newResponse: true);
      }
      debugPrint('Success Edit Products');
    }else{
      try{
        emit(FliedEditProductsState(err: resData['error']['message']??''));
        debugPrint('Filed Edit Products');
      }catch(e){
        debugPrint('Error Edit Products');
        emit(ErrorEditProductsState());
      }
    }
  }

  List<ProductModel> newArrivalProducts=[];
  void getNewArrivalProduct(){
    emit(LeadingGetNewArrivalProductState());
    newArrivalProducts=[];
    BasicRepository.getNewArrivalProduct().
    then((value){
      newArrivalProducts=value;
      debugPrint('Success Get New Arrival Product');
      emit(SuccessGetNewArrivalProductState());
    }).onError((error, stackTrace){
      debugPrint('Error Get New Arrival Product ${error.toString()}');
      emit(ErrorGetNewArrivalProductState());
    });
  }

  void deleteNewArrivalProduct({required String idProduct}){
    emit(LeadingDeleteNewArrivalProductState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteNewArrivalProduct(token: token ,idProduct: idProduct).
    then((value){
      debugPrint('Success Delete New Arrival Product');
      emit(SuccessDeleteNewArrivalProductState());
      getNewArrivalProduct();
    }).onError((error, stackTrace){
      debugPrint('Error Delete New Arrival Product ${error.toString()}');
      emit(ErrorDeleteNewArrivalProductState());
    });
  }

  List<ProductModel> trendingNowProducts=[];
  void getTrendingNowProduct(){
    emit(LeadingGetTrendingNowProductState());
    trendingNowProducts=[];
    BasicRepository.getTrendingNowProduct().
    then((value){
      trendingNowProducts=value;
      debugPrint('Success Get Trending Now Product');
      emit(SuccessGetTrendingNowProductState());
    }).onError((error, stackTrace){
      debugPrint('Error Get Trending Now Product ${error.toString()}');
      emit(ErrorGetTrendingNowProductState());
    });
  }

  void deleteTrendingNowProduct({required String idProduct}){
    emit(LeadingDeleteTrendingNowProductState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    BasicRepository.deleteTrendingNowProduct(token: token ,idProduct: idProduct).
    then((value){
      debugPrint('Success Delete Trending Now Product');
      emit(SuccessDeleteTrendingNowProductState());
      getTrendingNowProduct();
    }).onError((error, stackTrace){
      debugPrint('Error Delete Trending Now Product ${error.toString()}');
      emit(ErrorDeleteTrendingNowProductState());
    });
  }

  List<int> idList=[];
  int comNumberLength=10;

  List<ProductModel> productsTrendingNowList=[];
  void getAllProductsTrendingNow({required bool isTrendingNow}){
    emit(LeadingGetProductsState());
    productsTrendingNowList=[];
    idList=[];
    BasicRepository.getProduct().then((value){
      productsTrendingNowList= value;
      if(isTrendingNow){
        for (var ele in productsTrendingNowList) {
          if(trendingNowProducts.any((element) => element.id ==ele.id)){
            idList.add(trendingNowProducts.firstWhere((element) => element.id ==ele.id).id??-1);
          }
        }
      }else{
        for (var ele in productsTrendingNowList) {
          if(newArrivalProducts.any((element) => element.id ==ele.id)){
            idList.add(newArrivalProducts.firstWhere((element) => element.id ==ele.id).id??-1);
          }
        }
      }
      emit(SuccessGetProductsState());
      debugPrint('Success Get Products');
    }).onError((error, stackTrace){
      debugPrint('Error Get Products ${error.toString()}');
      emit(ErrorGetProductsState());
    });
  }

  void getSearchProductTrendingNow({required String textSearch}){
    emit(LeadingGetProductsState());
    productsTrendingNowList=[];
    BasicRepository.getSearchProduct(textSearch: textSearch).then((value){
      productsTrendingNowList= value;
      emit(SuccessGetProductsState());
      debugPrint('Success Get Search Product');
    }).onError((error, stackTrace){
      debugPrint('Error Get Search Product ${error.toString()}');
      emit(ErrorGetProductsState());
    });
  }

  void clearDate(){
    idList=[];
    emit(AnyBasicState());
  }


  void addInList(int id){
    if(idList.any((element) => element == id)){
      idList.remove(id);
    }else{
      if(idList.length <comNumberLength){
        idList.add(id);
      }
    }
    emit(AnyBasicState());
  }

  void addProductsInTrendingNow(){
    emit(LeadingAddTrendingNowProductState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    Map<String , dynamic > body = {
      'product_ids': idList.map((e) => e).toList()
    };
    debugPrint(body.toString());
    BasicRepository.addProductsInTrendingNow(token: token ,body: body).
    then((value){
      if(value['success']??false){
        debugPrint('Success Add Trending Now Product');
        emit(SuccessAddTrendingNowProductState());
        getTrendingNowProduct();
      }else{
        debugPrint('Filed Add Trending Now Product');
        emit(ErrorAddTrendingNowProductState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Trending Now Product ${error.toString()}');
      emit(ErrorAddTrendingNowProductState());
    });
  }

  void addProductsInNewArrival(){
    emit(LeadingAddNewArrivalProductState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    Map<String , dynamic > body = {
      'product_ids': idList.map((e) => e).toList()
    };
    debugPrint(body.toString());
    BasicRepository.addProductsInNewArrival(token: token ,body: body).
    then((value){
      if(value['success']??false){
        debugPrint('Success Add New Arrival Product');
        emit(SuccessAddNewArrivalProductState());
        getNewArrivalProduct();
      }else{
        debugPrint('Filed Add New Arrival Product');
        emit(ErrorAddNewArrivalProductState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add New Arrival Product ${error.toString()}');
      emit(ErrorAddNewArrivalProductState());
    });
  }







}