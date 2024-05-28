

import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/app_router.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/vendor_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:go_router/go_router.dart';

class VendorView extends StatefulWidget {
  const VendorView({Key? key,}) : super(key: key);

  @override
  State<VendorView> createState() => _VendorViewState();
}

class _VendorViewState extends State<VendorView> {

  final TextEditingController searchController=TextEditingController();
  FocusNode focusNode = FocusNode();
  String oldTextSearch='';

  @override
  void initState() {
    oldTextSearch='';
    BlocProvider.of<AccountsCubit>(context).getVendors();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit = AccountsCubit.get(context);
          return Scaffold(
              backgroundColor: ColorData.whiteColor,
              appBar: AppBar(
                title:const Text('Vendors'),
                actions: [
                  InkWell(
                      onTap: (){
                        GoRouter.of(context).push(AppRouter.kAddVendorView,
                            extra: {
                              'VendorModel':VendorModel(),
                              'IsEdit':false,
                            });
                      },
                      child: const Icon(Icons.add)),
                  SizedBox(width: SizeData.s20,)
                ],
              ),
              body:  Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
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
                                  cubit.getSearchVendors(text: searchController.text);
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
                                hintText: 'Search Vendors',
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
                                    cubit.getSearchVendors(text: searchController.text);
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
                                  cubit.getVendors();
                                },
                                child: Icon(Icons.refresh,color: ColorData.whiteColor,size: Unit(context).getWidthSize*0.08,))

                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: SizeData.s10,),
                  TotalCustom(total: cubit.vendorList.length),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetVendorState|| state is LeadingDeleteVendorState )?
                  const LoadingAppCustom():
                  Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: cubit.vendorList.length,
                        itemBuilder: (context,index){
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: InkWell(
                              onTap: (){
                                GoRouter.of(context).push(AppRouter.kAddVendorView,
                                    extra: {
                                      'VendorModel':cubit.vendorList[index],
                                      'IsEdit':true,
                                    });
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Name : ${cubit.vendorList[index].name??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Contact Person : ${cubit.vendorList[index].contactPerson??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                            SizedBox(height: SizeData.s10,),
                                            Text('Phone : ${cubit.vendorList[index].phoneNumber??''}',style: Styles.textStyle16.copyWith(
                                                color: ColorData.blackColor.withOpacity(0.7),
                                                fontSize: Unit(context).getWidthSize*0.045,
                                                fontWeight: FontWeightStyles.semiBold
                                              //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                            )),
                                          ],
                                        ),
                                        SizedBox(height: SizeData.s10,),

                                        Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: MainButtonCustom(text: 'Delete',fct: ()async{
                                                showDialog(context: context,
                                                    barrierDismissible: false,
                                                    builder: (context){
                                                      return Dialogs.showDefaultDialog(
                                                          title: 'Delete This Vendor',
                                                          context: context,
                                                          subTitle: 'You Sure Delete This Vendor',
                                                          fun: (){
                                                            cubit.deleteVendor(id: cubit.vendorList[index].id.toString());
                                                            Navigator.pop(context);
                                                          });
                                                    });
                                              },),
                                            ),
                                            SizedBox(width: SizeData.s15,),
                                            Expanded(
                                              child: MainButtonCustom(text: 'Call',
                                                fct: ()async{
                                                  var number = cubit.vendorList[index].phoneNumber??''; //set the number here
                                                  bool? res = await FlutterPhoneDirectCaller.callNumber(number);
                                                },),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10,),
                                      ],
                                    ),
                                  ),

                                  Divider(color: ColorData.blackColor,indent: 2),
                                ],
                              ),
                            ),
                          );
                        }),
                  ),
                ],
              )
          );
        },
        listener: (context,state){

        });
  }
}
