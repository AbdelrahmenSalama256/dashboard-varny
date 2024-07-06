
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_home_custom.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ReportsView extends StatelessWidget {
  const ReportsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reports',
            style: TextStyle(
                fontWeight: FontWeightStyles.black,
                fontSize: Unit(context).getWidthSize*0.08
            )),
        centerTitle: true,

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
                    title: 'Inventory',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kInventoryReportView,);
                    },
                    icons: Icons.home_filled,
                    color: ColorData.blueColor,
                  ),
                  CardHomeCustom(
                    title: 'Stock',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kStockReportView,);
                    },
                    icons: Icons.pages_outlined,
                    color: ColorData.primaryColor,
                  ),
                  CardHomeCustom(
                    title: 'Purchases',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kPurchasesReportView,);
                    },
                    icons: Icons.list_alt,
                    color: ColorData.blueColor,
                  ),
                  CardHomeCustom(
                    title: 'Sales',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kSalesReportView,);
                    },
                    icons: Icons.library_books,
                    color: ColorData.greenColor,
                  ),
                  CardHomeCustom(
                    title: 'Customers',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kCustomerReportView,);
                    },
                    icons: Icons.person,
                    color: ColorData.blueColor,
                  ),
                  CardHomeCustom(
                    title: 'Cash',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kCashReportView,);
                    },
                    icons: Icons.monetization_on_outlined,
                    color: ColorData.primaryColor,
                    isShowDriver: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
