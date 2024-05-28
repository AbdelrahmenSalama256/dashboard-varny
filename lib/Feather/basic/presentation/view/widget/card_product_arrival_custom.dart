
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';

class CardProductArrivalCustom extends StatelessWidget {
  final ProductModel productModel;
  final bool newArrival;
  bool ? notShowDelete;
  CardProductArrivalCustom({Key? key, required this.productModel, required this.newArrival , this.notShowDelete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              CacheImageCustom(image: '${ConstantData.baseImage}${productModel.productImg??''}',
                height: Unit(context).getWidthSize*0.25,
                boxFit: BoxFit.fill,
                width: Unit(context).getWidthSize*0.25,),
              SizedBox(width: SizeData.s15,),
              Expanded(child:
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(productModel.nameEn??'',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                  SizedBox(height: SizeData.s10,),

                  Text(productModel.nameAr??'',style: Styles.textStyle16.copyWith(
                      color: ColorData.blackColor.withOpacity(0.7),
                      fontSize: Unit(context).getWidthSize*0.045,
                      fontWeight: FontWeightStyles.semiBold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  )),
                ],
              )),
              (notShowDelete??false)?Container():SizedBox(width: SizeData.s10,),
              (notShowDelete??false)?Container():InkWell(
                onTap: (){
                  showDialog(context: context,
                      barrierDismissible: false,
                      builder: (context){
                        return Dialogs.showDefaultDialog(
                            title: (newArrival)?'Delete Product New Arrival':'Delete Product Trending New',
                            context: context,
                            subTitle: (newArrival)?'You Sure Delete Product New Arrival':'Delete Product Trending New',
                            fun: (){
                              if(newArrival){
                                BlocProvider.of<BasicCubit>(context).deleteNewArrivalProduct(
                                idProduct: productModel.id.toString(),);
                              }else{
                                BlocProvider.of<BasicCubit>(context).deleteTrendingNowProduct(
                                  idProduct: productModel.id.toString(),);
                              }
                              Navigator.pop(context);
                            });
                      });
                },
                child: Icon(IconlyLight.delete,
                  color: ColorData.primaryColor,
                  size: Unit(context).getWidthSize*0.1,),
              ),
            ],
          ),
          SizedBox(height: SizeData.s10,),
          Text('Final Price : ${productModel.finalPrice??''}',style: Styles.textStyle16.copyWith(
              color: ColorData.primaryColor.withOpacity(0.7),
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),
          SizedBox(height: SizeData.s10,),
          Text('Offer : ${(((productModel.discount??0)/(productModel.price??0))*100).toStringAsFixed(2)}%',style: Styles.textStyle16.copyWith(
              color: ColorData.primaryColor.withOpacity(0.7),
              fontSize: Unit(context).getWidthSize*0.045,
              fontWeight: FontWeightStyles.semiBold
            //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
          )),
          SizedBox(height: SizeData.s10,),

        ],
      ),
    );
  }
}
