
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class BestOfferProductView extends StatefulWidget {
  const BestOfferProductView({Key? key}) : super(key: key);

  @override
  State<BestOfferProductView> createState() => _BestOfferProductViewState();
}

class _BestOfferProductViewState extends State<BestOfferProductView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getBestOfferProduct(newResponse: true);
    setupScrollController(context);
    super.initState();
  }

  final scrollController= ScrollController();
  void setupScrollController(context) {
    scrollController.addListener(() {
      if (scrollController.position.atEdge) {
        if (scrollController.position.pixels != 0) {
          BlocProvider.of<BasicCubit>(context).pageBestOfferProducts++;
          BlocProvider.of<BasicCubit>(context).getBestOfferProduct(newResponse: false);
        }
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title: const Text('Best Offer'),
              ),
              body:  Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.bestOfferProducts.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetBestOfferProductState || state is LeadingDeleteProductsState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        controller: scrollController,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.bestOfferProducts.length+((cubit.isLoadingBestOfferProducts)?1:0),
                        itemBuilder: (context,index){
                          if(index < cubit.bestOfferProducts.length){
                            return Column(
                              children: [
                                CardProductCustom(
                                  pageName: 'BestOffer',
                                  isNotShowDelete: true,
                                  productModel: cubit.bestOfferProducts[index],
                                ),
                                Divider(color: ColorData.gray4Color,indent: 3),
                              ],
                            );
                          }else{
                            return const LoadingAppCustom();
                          }
                        }),
                  ),
                ],
              )
          );
        },
        listener: (context,state){});
  }
}
