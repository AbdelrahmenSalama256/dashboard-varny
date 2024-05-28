
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_home_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainProductView extends StatelessWidget {
  const MainProductView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Product'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(SizeData.s20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [

            Container(
              padding: EdgeInsets.symmetric(vertical: SizeData.s5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(SizeData.s10),
                color: ColorData.whiteColor,
              ),
              child: Column(
                children: [
                  CardHomeCustom(
                    title: 'Products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kProductView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Add Products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kAddProductView,
                      extra: {
                        'ProductModel':ProductModel(),
                        'IsEdit':false,
                        'Id':'',
                        'PageName':'',
                      });
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Trending Now Products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kTrendingNowProductView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'New Arrival Products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kNewArrivalView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Best Offer Products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kBestOfferProductView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Get Product by Category',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kGetProductByCategoryView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Get Product by SubCategory',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kGetProductBySubCategoryView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                  ),

                  CardHomeCustom(
                    title: 'Search in products',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kSearchProductView);
                    },
                    icons: Icons.shopping_basket,
                    color: ColorData.primaryColor,
                    isShowDriver: true,
                  ),
                ],
              ),
            )



          ],
        ),
      ),
    );
  }
}
