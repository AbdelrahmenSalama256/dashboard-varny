
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_arrival_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class NewArrivalView extends StatefulWidget {
  const NewArrivalView({Key? key}) : super(key: key);

  @override
  State<NewArrivalView> createState() => _NewArrivalViewState();
}

class _NewArrivalViewState extends State<NewArrivalView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getNewArrivalProduct();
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
                title: const Text('New Arrival Product'),
                actions: [
                  InkWell(
                      onTap: (){
                        if(cubit.newArrivalProducts.length < cubit.comNumberLength){
                          GoRouter.of(context).push(AppRouter.kAddTrendingNowView,extra: false);
                        }else{
                          showDialog(context: context,
                              barrierDismissible: false,
                              builder: (context){
                                return Dialogs.showDefaultDialog(
                                    title: '',
                                    context: context,
                                    subTitle: 'Total New Arrival Product more then or equal ${cubit.comNumberLength}',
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
                  TotalCustom(total: cubit.newArrivalProducts.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetNewArrivalProductState || state is LeadingDeleteNewArrivalProductState)?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.newArrivalProducts.length,
                        itemBuilder: (context,index){
                          return Column(
                            children: [
                                CardProductArrivalCustom(
                                newArrival: true,
                                productModel: cubit.newArrivalProducts[index],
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
