
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:dasboard_varny/Feather/basic/presentation/view/widget/card_product_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchProductView extends StatefulWidget {
  const SearchProductView({Key? key}) : super(key: key);

  @override
  State<SearchProductView> createState() => _SearchProductViewState();
}

class _SearchProductViewState extends State<SearchProductView> {
  final TextEditingController searchController=TextEditingController();
  FocusNode searchNode=FocusNode();
  String oldTextSearch='';

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).searchProducts=[];
    oldTextSearch='';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(title: const Text('Search Products')),
      body: BlocBuilder<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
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
                              cubit.getSearchProduct(textSearch: searchController.text);
                            }
                          },
                          onTap: (){
                            if(searchController.selection == TextSelection.fromPosition(TextPosition(offset: searchController.text.length -1))){
                              searchController.selection = TextSelection.fromPosition(TextPosition(offset: searchController.text.length));
                            }
                          },
                          focusNode: searchNode,
                          autofocus: true,
                          textInputAction:TextInputAction.next,
                          keyboardType:TextInputType.text ,
                          controller: searchController,
                          textAlign: TextAlign.start,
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
                        ))

                      ],
                    ),
                  ],
                ),
              ),


              SizedBox(height: SizeData.s10,),
              TotalCustom(total: cubit.searchProducts.length),
              SizedBox(height: SizeData.s10,),

              (state is LeadingGetSearchProductState)?
              const LoadingAppCustom():
              Expanded(
                child: ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.searchProducts.length,
                    itemBuilder: (context,index){
                      return Column(
                        children: [
                          CardProductCustom(
                            pageName: 'SearchProducts',
                            id: searchController.text,
                            productModel: cubit.searchProducts[index],
                          ),
                          Divider(color: ColorData.gray4Color,indent: 3),
                        ],
                      );
                    }),
              )



            ],
          );
        },
      ),

    );
  }
}

