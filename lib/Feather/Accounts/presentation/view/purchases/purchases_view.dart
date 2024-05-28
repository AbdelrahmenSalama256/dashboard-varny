

import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_home_custom.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PurchasesView extends StatelessWidget {
  const PurchasesView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Purchases',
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
                    title: 'Vendors',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kVendorView,);
                    },
                    icons: Icons.people_alt,
                    color: ColorData.greenColor,
                  ),
                  CardHomeCustom(
                    title: 'Bills',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kBillView,);
                    },
                    icons: Icons.library_books_outlined,
                    color: ColorData.greenColor,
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
