
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetProductByCategoryView extends StatefulWidget {
  const GetProductByCategoryView({Key? key}) : super(key: key);

  @override
  State<GetProductByCategoryView> createState() => _GetProductByCategoryViewState();
}

class _GetProductByCategoryViewState extends State<GetProductByCategoryView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).deleteProductCategory();
    BlocProvider.of<BasicCubit>(context).getCategory();
    super.initState();
  }

  String ? idParent;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
            appBar: AppBar(
              title: const Text('Product By Category'),
            ),
            body: Column(
              children: [
                SizedBox(height: SizeData.s10,),
                (state is LeadingGetCategoryState)?
                const LoadingAppCustom():
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: DropdownCustom(
                      value: idParent,
                      items: [
                        ...cubit.categoryList.map((e){
                          return DropdownMenuItem(
                              value: e.id.toString(),
                              child: Text('${e.categoryNameEn} || ${e.categoryNameAr}',)
                          );}),
                      ],
                      onChanged: (val){
                        setState(() {
                          idParent= val.toString();
                        });
                        cubit.getProductByCategories(categoryId: val.toString());
                      }

                  ),
                ),
                SizedBox(height: SizeData.s10,),

                TotalCustom(total: cubit.productCategory.length),
                SizedBox(height: SizeData.s10,),
                (state is LeadingGetProductByCategoryState || state is LeadingDeleteProductsState)?
                const LoadingAppCustom():
                Expanded(
                  child: ListView.builder(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      itemCount: cubit.productCategory.length,
                      itemBuilder: (context,index){
                        return Column(
                          children: [
                            CardProductCustom(
                              pageName: 'ProductByCategory',
                              id: idParent,
                              productModel: cubit.productCategory[index],
                            ),
                            Divider(color: ColorData.gray4Color,indent: 3),
                          ],
                        );
                      }),
                ),

              ],
            ),
          );
        }, listener:  (context,state){

    });
  }
}
