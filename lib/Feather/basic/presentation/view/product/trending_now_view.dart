

import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_arrival_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class TrendingNowProductView extends StatefulWidget {
  const TrendingNowProductView({Key? key}) : super(key: key);

  @override
  State<TrendingNowProductView> createState() => _TrendingNowProductViewState();
}

class _TrendingNowProductViewState extends State<TrendingNowProductView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getTrendingNowProduct();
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
                title: const Text('Trending Now Product'),
                actions: [
                  InkWell(
                      onTap: (){
                        if(cubit.trendingNowProducts.length < cubit.comNumberLength){
                          GoRouter.of(context).push(AppRouter.kAddTrendingNowView,extra: true);
                        }else{
                          showDialog(context: context,
                              barrierDismissible: false,
                              builder: (context){
                                return Dialogs.showDefaultDialog(
                                    title: '',
                                    context: context,
                                    subTitle: 'Total Trending New Product more then or equal ${cubit.comNumberLength}',
                                    fun: (){
                                      Navigator.pop(context);
                                    });
                              });

                        }

                      },
                      child: const Icon(Icons.add)),
                  SizedBox(width: SizeData.s20,)
                ],
              ),
              body:  Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.trendingNowProducts.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetTrendingNowProductState || state is LeadingDeleteTrendingNowProductState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.trendingNowProducts.length,
                        itemBuilder: (context,index){
                          return Column(
                            children: [
                              CardProductArrivalCustom(
                                newArrival: false,
                                productModel: cubit.trendingNowProducts[index],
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
