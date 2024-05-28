

import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Feather/User/presentation/view/widget/card_home_custom.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainCategoryView extends StatelessWidget {
  const MainCategoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Category'),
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
                    title: 'Category',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kCategoryView);
                    },
                    icons: Icons.category,
                    color: ColorData.blueColor,
                  ),

                  CardHomeCustom(
                    title: 'Sub Category',
                    fct: (){
                      GoRouter.of(context).push(AppRouter.kSubCategoryView);
                    },
                    icons: Icons.category,
                    color: ColorData.blueColor,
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
