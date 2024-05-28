
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_arrival_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:group_button/group_button.dart';

class AddTrendingNowView extends StatefulWidget {
  final bool isTrendingNow;
  const AddTrendingNowView({Key? key, required this.isTrendingNow}) : super(key: key);

  @override
  State<AddTrendingNowView> createState() => _AddTrendingNowViewState();
}

class _AddTrendingNowViewState extends State<AddTrendingNowView> {


  @override
  void initState() {
    oldTextSearch='';
    BlocProvider.of<BasicCubit>(context).clearDate();
    BlocProvider.of<BasicCubit>(context).getAllProductsTrendingNow(isTrendingNow: widget.isTrendingNow);
    super.initState();
  }

  GroupButtonController controllerTrendingNow = GroupButtonController();
  final TextEditingController searchController=TextEditingController();
  FocusNode focusNode = FocusNode();
  String oldTextSearch='';

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
              backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title: Text(widget.isTrendingNow? 'Add Trending Now' : 'Add New Arrival'),
              ),
              body:
              (state is LeadingAddTrendingNowProductState || state is LeadingAddNewArrivalProductState)?
              const Center(child: LoadingAppCustom()): Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: SizeData.s15 ,vertical: SizeData.s10),
                        color: ColorData.primaryColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(child: TextFormField(
                                  onEditingComplete: (){
                                    if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                      oldTextSearch=searchController.text;
                                      cubit.getSearchProductTrendingNow(textSearch: searchController.text);
                                    }
                                  },
                                  onTap: (){
                                    if(searchController.selection == TextSelection.fromPosition(TextPosition(offset: searchController.text.length -1))){
                                      searchController.selection = TextSelection.fromPosition(TextPosition(offset: searchController.text.length));
                                    }
                                  },
                                  textInputAction:TextInputAction.next,
                                  keyboardType:TextInputType.text ,
                                  controller: searchController,
                                  textAlign: TextAlign.start,
                                  focusNode: focusNode,
                                  style:  TextStyle(
                                    color: const Color(0XFF090A0A),
                                    fontWeight: FontWeight.w400,
                                    fontSize: Unit(context).getWidthSize*0.035,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Search Products',
                                    hintStyle: Styles.textStyle16.copyWith(
                                      fontSize: Unit(context).getWidthSize*0.035,
                                      color: ColorData.blackColor,
                                      // fontFamily: context.locale == const Locale('ar')? Styles.fontFamily2:Styles.fontFamily
                                    ),
                                    filled: true,
                                    fillColor: ColorData.whiteColor,
                                    suffixIcon:
                                    IconButton(onPressed: (){
                                      if(searchController.text.isNotEmpty && searchController.text !=oldTextSearch){
                                        oldTextSearch=searchController.text;
                                        cubit.getSearchProduct(textSearch: searchController.text);
                                      }
                                    }, icon:  Icon(Icons.search,color: ColorData.primaryColor,)),
                                    contentPadding:const  EdgeInsets.all(5),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide:BorderSide(color:ColorData.whiteColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide:BorderSide(color:ColorData.whiteColor),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide:const BorderSide(color:Colors.red),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(5),
                                      borderSide: BorderSide(color:ColorData.whiteColor),
                                    ),
                                  ),
                                )),
                                const SizedBox(width: 10,),
                                InkWell(
                                  onTap: (){
                                    focusNode.unfocus();
                                    searchController.clear();
                                    cubit.getAllProductsTrendingNow(isTrendingNow: widget.isTrendingNow);
                                  },
                                    child: Icon(Icons.refresh,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,))

                              ],
                            ),
                          ],
                        ),
                      ),

                      (state is LeadingGetProductsState)?
                      const LoadingAppCustom():
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(bottom: 100),
                          physics: const BouncingScrollPhysics(),
                          child: GroupButton(
                            controller: controllerTrendingNow,
                              isRadio: false,
                              enableDeselect: true,
                              buttonIndexedBuilder: (select ,index ,context ){
                              bool s =(cubit.idList.any((element) => element == cubit.productsTrendingNowList[index].id));
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        (cubit.idList.length < cubit.comNumberLength)?
                                        Icon(s?Icons.check_box:Icons.check_box_outline_blank,color: ColorData.primaryColor):
                                        //Icon(s?Icons.check_box:Icons.check_box_outline_blank,color: ColorData.primaryColor)
                                        (s)?Icon(Icons.check_box,color: ColorData.primaryColor):Container(),

                                        ((cubit.idList.length < cubit.comNumberLength) || s)?
                                        const SizedBox(width: 10,):Container(),
                                        Expanded(
                                          child: CardProductArrivalCustom(
                                            newArrival: false,
                                            notShowDelete: true,
                                            productModel: cubit.productsTrendingNowList[index],
                                          ),
                                        )
                                      ],
                                    ),
                                    Divider(color: ColorData.gray4Color,indent: 3),
                                  ],
                                ),
                              );
                              },
                            onSelected: (_,index,select){
                                cubit.addInList(cubit.productsTrendingNowList[index].id??0);
                            },
                            buttons: [...cubit.productsTrendingNowList],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: ColorData.gray4Color,
                      padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 15),
                      child: Row(
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                             Text('${cubit.idList.length}',
                             style: Styles.textStyle16.copyWith(
                               color: ColorData.primaryColor,
                               fontWeight: FontWeightStyles.bold,
                               fontSize: Unit(context).getWidthSize*0.045,
                             ),) ,
                              const SizedBox(height: 5,),
                              Text('Products',
                                style: Styles.textStyle16.copyWith(
                                  color: ColorData.blackColor,
                                  fontWeight: FontWeightStyles.semiBold,
                                  fontSize: Unit(context).getWidthSize*0.035,
                                ),)
                            ],
                          ),
                          const SizedBox(width: 15,),
                          Expanded(
                            child: MainButtonCustom(
                              text: 'Add Products',
                              fct: (){
                                if(cubit.idList.isNotEmpty){
                                  if(widget.isTrendingNow){
                                    cubit.addProductsInTrendingNow();
                                  }else{
                                    cubit.addProductsInNewArrival();
                                  }
                                }else{
                                  showErrorToast(context: context,msg: 'No Select Products');
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              )
          );
        },
        listener: (context,state){
          if(state is SuccessAddTrendingNowProductState || state is SuccessAddNewArrivalProductState){
            Navigator.of(context).pop();
          }else if(state is ErrorAddTrendingNowProductState || state is ErrorAddNewArrivalProductState ){
            showErrorToast(context: context,msg: 'Error Upload');
          }
        });
  }
}
