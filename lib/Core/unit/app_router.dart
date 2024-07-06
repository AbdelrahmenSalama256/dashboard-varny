import 'package:dasboard_varny/Feather/Accounts/presentation/view/order/edit_order_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/order/order_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/pdf_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/bill/add_bill_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/bill/bill_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/bill/search_product_bill_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/purchases_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/vendor/add_vendor_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/purchases/vendor/vendor_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/cash_report_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/customer_report_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/inventory_report_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/purchases_report_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/reports_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/sales_report_view.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/view/reports/stock_report_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/login_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/home_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/add_social_media_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/add_term_conditions_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/open_time_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/setting_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/social_media_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/setting/term_conditions_view.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/splash_view.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/banner_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/brand/add_brand_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/brand/brand_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/categoty/add_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/categoty/add_sub_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/categoty/category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/categoty/main_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/categoty/sub_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/add_product_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/add_trending_now_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/best_offer_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/get_product_by_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/get_product_by_sub_category_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/main_product_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/new_arrival_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/product_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/search_product_view.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/product/trending_now_view.dart';
import 'package:go_router/go_router.dart';


abstract class AppRouter {

  static const kSplashView='/SplashView';
  static const kLoginView='/LoginView';
  static const kHomeView='/HomeView';

  static const kBannerView='/BannerView';
  static const kBrandView='/BrandView';
  static const kAddBrandView='/AddBrandView';
  static const kMainCategoryView='/MainCategoryView';
  static const kCategoryView='/CategoryView';
  static const kAddCategoryView='/AddCategoryView';
  static const kSubCategoryView='/SubCategoryView';
  static const kAddSubCategoryView='/AddSubCategoryView';
  static const kMainProductView='/MainProductView';
  static const kProductView='/ProductView';
  static const kAddProductView='/AddProductView';
  static const kTrendingNowProductView='/TrendingNowProductView';
  static const kBestOfferProductView='/BestOfferProductView';
  static const kSearchProductView='/SearchProductView';
  static const kGetProductByCategoryView='/GetProductByCategoryView';
  static const kGetProductBySubCategoryView='/GetProductBySubCategoryView';
  static const kNewArrivalView='/NewArrivalView';
  static const kAddTrendingNowView='/AddTrendingNowView';

  static const kSettingView='/SettingView';
  static const kTermAndConditionsView='/TermAndConditionsView';
  static const kAddTermAndConditionsView='/AddTermAndConditionsView';
  static const kSocialMediaView='/SocialMediaView';
  static const kAddSocialMediaView='/AddSocialMediaView';
  static const kOpenCloseTimeView='/OpenCloseTimeView';

  static const kPurchasesView='/PurchasesView';
  static const kVendorView='/VendorView';
  static const kAddVendorView='/AddVendorView';
  static const kReportsView='/ReportsView';
  static const kInventoryReportView='/InventoryReportView';
  static const kStockReportView='/StockReportView';
  static const kCustomerReportView='/CustomerReportView';
  static const kSalesReportView='/SalesReportView';
  static const kCashReportView='/CashReportView';
  static const kPurchasesReportView='/PurchasesReportView';
  static const kBillView='/BillView';
  static const kAddBillView='/AddBillView';
  static const kSearchProductBillView='/SearchProductBillView';

  static const kOrderView='/OrderView';
  static const kEditOrderView='/EditOrderView';
  static const kPdfView='/PdfView';



  static final router = GoRouter(
    routes: [
      GoRoute(
          path: '/',
          builder: (context, state)=> const SplashView()),
      GoRoute(
          path: kLoginView,
          builder: (context, state)=> LoginView()),
      GoRoute(
          path: kHomeView,
          builder: (context, state)=> HomeView()),
      GoRoute(
          path: kBannerView,
          builder: (context, state)=> const BannerView()),
      GoRoute(
          path: kBrandView,
          builder: (context, state)=> const BrandView()),
      GoRoute(
          path: kAddBrandView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddBrandView(
              brandModel: ex['BrandModel'],
              isEdit: ex['IsEdit'],
            );
          }),
      GoRoute(
          path: kMainCategoryView,
          builder: (context, state)=> const MainCategoryView()),
      GoRoute(
          path: kCategoryView,
          builder: (context, state)=> const CategoryView()),
      GoRoute(
          path: kAddCategoryView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddCategoryView(
              categoryModel: ex['CategoryModel'],
              isEdit: ex['IsEdit'],
            );
          }),
      GoRoute(
          path: kSubCategoryView,
          builder: (context, state)=> const SubCategoryView()),
      GoRoute(
          path: kAddSubCategoryView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddSubCategoryView(
              categoryModel: ex['CategoryModel'],
              isEdit: ex['IsEdit'],
            );
          }),

      GoRoute(
          path: kProductView,
          builder: (context, state)=> const ProductView()),
      GoRoute(
          path: kMainProductView,
          builder: (context, state)=> const MainProductView()),
      GoRoute(
          path: kAddProductView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddProductView(
              productModel: ex['ProductModel'],
              isEdit: ex['IsEdit'],
              id: ex['Id'],
              pageName: ex['PageName'],
            );
          }),
      GoRoute(
          path: kTrendingNowProductView,
          builder: (context, state)=>  const TrendingNowProductView()),
      GoRoute(
          path: kBestOfferProductView,
          builder: (context, state)=>  const BestOfferProductView()),

      GoRoute(
          path: kSearchProductView,
          builder: (context, state)=>  const SearchProductView()),

      GoRoute(
          path: kGetProductByCategoryView,
          builder: (context, state)=>  const GetProductByCategoryView()),

      GoRoute(
          path: kGetProductBySubCategoryView,
          builder: (context, state)=>  const GetProductBySubCategoryView()),
      GoRoute(
          path: kNewArrivalView,
          builder: (context, state)=>  const NewArrivalView()),
      GoRoute(
          path: kAddTrendingNowView,
          builder: (context, state)=> AddTrendingNowView(isTrendingNow: state.extra as bool)),
      GoRoute(
          path: kSettingView,
          builder: (context, state)=> const SettingView()),
      GoRoute(
          path: kTermAndConditionsView,
          builder: (context, state)=> TermAndConditionsView(isTerm: state.extra as bool,)),
      GoRoute(
          path: kAddTermAndConditionsView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic > ;
            return AddTermAndConditionsView(
              isEdit: ex['IsEdit'],
              isTerm: ex['IsTerm'],
              policyModel: ex['PolicyModel'],
            );
          }),
      GoRoute(
          path: kSocialMediaView,
          builder: (context, state)=> const SocialMediaView()),
      GoRoute(
          path: kOpenCloseTimeView,
          builder: (context, state)=> const OpenCloseTimeView()),
      GoRoute(
          path: kAddSocialMediaView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic > ;
            return AddSocialMediaView(
              isEdit: ex['IsEdit'],
              socialMediaModel: ex['SocialMediaModel'],
            );
          }),

      GoRoute(
          path: kPurchasesView,
          builder: (context, state)=> const PurchasesView()),
      GoRoute(
          path: kVendorView,
          builder: (context, state)=> const VendorView()),
      GoRoute(
          path: kAddVendorView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddVendorView(
              vendorModel: ex['VendorModel'],
              isEdit: ex['IsEdit'],
            );
          }),
      GoRoute(
          path: kReportsView,
          builder: (context, state)=> const ReportsView()),
      GoRoute(
          path: kInventoryReportView,
          builder: (context, state)=> const InventoryReportView()),
      GoRoute(
          path: kStockReportView,
          builder: (context, state)=> const StockReportView()),
      GoRoute(
          path: kCustomerReportView,
          builder: (context, state)=> const CustomerReportView()),
      GoRoute(
          path: kSalesReportView,
          builder: (context, state)=> const SalesReportView()),
      GoRoute(
          path: kCashReportView,
          builder: (context, state)=> const CashReportView()),
      GoRoute(
          path: kPurchasesReportView,
          builder: (context, state)=> const PurchasesReportView()),
      GoRoute(
          path: kBillView,
          builder: (context, state)=> const BillView()),
      GoRoute(
          path: kAddBillView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return AddBillView(
              detailsBillModel: ex['DetailsBillModel'],
              isEdit: ex['IsEdit'],
            );
          }),
      GoRoute(
          path: kSearchProductBillView,
          builder: (context, state)=> SearchProductBillView(isOrder:state.extra as bool,)),
      GoRoute(
          path: kOrderView,
          builder: (context, state)=> const OrderView()),
      GoRoute(
          path: kEditOrderView,
          builder: (context, state){
            Map<String , dynamic > ex = state.extra as Map<String , dynamic>;
            return EditOrderView(
              orderModel: ex['OrderModel'],
            );
          }),
      GoRoute(
          path: kPdfView,
          builder: (context, state)=> const PdfView()),

    ],
  );
}