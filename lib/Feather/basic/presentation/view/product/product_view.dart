
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


class ProductView extends StatefulWidget {
  const ProductView({Key? key}) : super(key: key);

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title: const Text('Products'),
              ),
              body:  Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.productsList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetProductsState || state is LeadingDeleteProductsState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.productsList.length,
                        itemBuilder: (context,index){
                          return Column(
                            children: [
                              CardProductCustom(
                                pageName: 'AllProduct',
                                productModel: cubit.productsList[index],
                              ),
                              Divider(color: ColorData.gray4Color,indent: 3),
                            ],
                          );
                        }),
                  ),
                ],
              )
          );
        },
        listener: (context,state){});
  }
}
