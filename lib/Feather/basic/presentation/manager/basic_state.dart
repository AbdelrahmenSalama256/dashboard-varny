
abstract class BasicState{}

class BasicInitialState extends BasicState{}

class AnyBasicState extends BasicState{}


//--------------BANNER------------------

class LeadingGetBannerState extends BasicState{}
class SuccessGetBannerState extends BasicState{}
class ErrorGetBannerState extends BasicState{}

class LeadingAddBannerState extends BasicState{}
class SuccessAddBannerState extends BasicState{}
class ErrorAddBannerState extends BasicState{}

class LeadingDeleteBannerState extends BasicState{}
class SuccessDeleteBannerState extends BasicState{}
class ErrorDeleteBannerState extends BasicState{}

//--------------BRAND------------------

class LeadingGetBrandState extends BasicState{}
class SuccessGetBrandState extends BasicState{}
class ErrorGetBrandState extends BasicState{}

class LeadingAddBrandState extends BasicState{}
class SuccessAddBrandState extends BasicState{}
class ErrorAddBrandState extends BasicState{}

class LeadingEditBrandState extends BasicState{}
class SuccessEditBrandState extends BasicState{}
class ErrorEditBrandState extends BasicState{}

class LeadingDeleteBrandState extends BasicState{}
class SuccessDeleteBrandState extends BasicState{}
class ErrorDeleteBrandState extends BasicState{}

//--------------CATEGORY------------------

class LeadingGetCategoryState extends BasicState{}
class SuccessGetCategoryState extends BasicState{}
class ErrorGetCategoryState extends BasicState{}

class LeadingAddCategoryState extends BasicState{}
class SuccessAddCategoryState extends BasicState{}
class ErrorAddCategoryState extends BasicState{}

class LeadingEditCategoryState extends BasicState{}
class SuccessEditCategoryState extends BasicState{}
class ErrorEditCategoryState extends BasicState{}

class LeadingDeleteCategoryState extends BasicState{}
class SuccessDeleteCategoryState extends BasicState{}
class ErrorDeleteCategoryState extends BasicState{}

//--------------SUBCATEGORY------------------

class LeadingGetSubCategoryState extends BasicState{}
class SuccessGetSubCategoryState extends BasicState{}
class ErrorGetSubCategoryState extends BasicState{}

class LeadingAddSubCategoryState extends BasicState{}
class SuccessAddSubCategoryState extends BasicState{}
class ErrorAddSubCategoryState extends BasicState{}

class LeadingEditSubCategoryState extends BasicState{}
class SuccessEditSubCategoryState extends BasicState{}
class ErrorEditSubCategoryState extends BasicState{}

class LeadingDeleteSubCategoryState extends BasicState{}
class SuccessDeleteSubCategoryState extends BasicState{}
class ErrorDeleteSubCategoryState extends BasicState{}

//--------------PRODUCT------------------

class LeadingGetProductsState extends BasicState{}
class SuccessGetProductsState extends BasicState{}
class ErrorGetProductsState extends BasicState{}

class LeadingGetBestOfferProductState extends BasicState{}
class LeadingPaginateGetBestOfferProductState extends BasicState{}
class SuccessGetBestOfferProductState extends BasicState{}
class EmptyGetBestOfferProductState extends BasicState{}
class ErrorGetBestOfferProductState extends BasicState{}

class LeadingGetTrendingNowProductState extends BasicState{}
class SuccessGetTrendingNowProductState extends BasicState{}
class ErrorGetTrendingNowProductState extends BasicState{}

class LeadingDeleteTrendingNowProductState extends BasicState{}
class SuccessDeleteTrendingNowProductState extends BasicState{}
class ErrorDeleteTrendingNowProductState extends BasicState{}

class LeadingAddTrendingNowProductState extends BasicState{}
class SuccessAddTrendingNowProductState extends BasicState{}
class ErrorAddTrendingNowProductState extends BasicState{}

class LeadingGetNewArrivalProductState extends BasicState{}
class SuccessGetNewArrivalProductState extends BasicState{}
class ErrorGetNewArrivalProductState extends BasicState{}

class LeadingDeleteNewArrivalProductState extends BasicState{}
class SuccessDeleteNewArrivalProductState extends BasicState{}
class ErrorDeleteNewArrivalProductState extends BasicState{}

class LeadingAddNewArrivalProductState extends BasicState{}
class SuccessAddNewArrivalProductState extends BasicState{}
class ErrorAddNewArrivalProductState extends BasicState{}

class LeadingDeleteProductsState extends BasicState{}
class SuccessDeleteProductsState extends BasicState{}
class ErrorDeleteProductsState extends BasicState{}

class LeadingGetProductByCategoryState extends BasicState{}
class SuccessGetProductByCategoryState extends BasicState{}
class ErrorGetProductByCategoryState extends BasicState{}

class LeadingGetProductBySubCategoryState extends BasicState{}
class SuccessGetProductBySubCategoryState extends BasicState{}
class ErrorGetProductBySubCategoryState extends BasicState{}

class LeadingGetSearchProductState extends BasicState{}
class SuccessGetSearchProductState extends BasicState{}
class ErrorGetSearchProductState extends BasicState{}

class LeadingAddProductsState extends BasicState{}
class SuccessAddProductsState extends BasicState{}
class FliedAddProductsState extends BasicState{
  String? err;
  FliedAddProductsState({this.err});
}
class ErrorAddProductsState extends BasicState{}

class LeadingEditProductsState extends BasicState{}
class SuccessEditProductsState extends BasicState{}
class FliedEditProductsState extends BasicState{
  String? err;
  FliedEditProductsState({this.err});
}
class ErrorEditProductsState extends BasicState{}




