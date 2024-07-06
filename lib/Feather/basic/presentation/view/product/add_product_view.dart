
import 'dart:io';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/error_msg_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/font_weiget_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/drop_down_custom.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/basic/data/model/product_model.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

class AddProductView extends StatefulWidget {
  final ProductModel productModel;
  final bool isEdit;
  final String id;
  final String pageName;
  const AddProductView({Key? key, required this.productModel, required this.isEdit, required this.id, required this.pageName}) : super(key: key);

  @override
  State<AddProductView> createState() => _AddProductViewState();
}

class _AddProductViewState extends State<AddProductView> {

  final TextEditingController titleArController=TextEditingController();
  final TextEditingController titleEnController=TextEditingController();
  final TextEditingController descriptionEnController=TextEditingController();
  final TextEditingController descriptionArController=TextEditingController();
  final TextEditingController unitCostController=TextEditingController();
  final TextEditingController discountStartController=TextEditingController();
  final TextEditingController discountEndController=TextEditingController();
  final TextEditingController priceController=TextEditingController();
  final TextEditingController discountController=TextEditingController();
  final TextEditingController stocksController=TextEditingController();
  final TextEditingController outQtyController=TextEditingController();
  final TextEditingController inQtyController=TextEditingController();
  final TextEditingController barCodeController=TextEditingController();

  GlobalKey<FormState> kForm=GlobalKey<FormState>();

  String ? idBrand;
  String ? idCategory;
  String ? idSubCategory;

  FocusNode titleArFocus=FocusNode();
  FocusNode titleEnFocus=FocusNode();
  FocusNode unitCostFocus=FocusNode();
  FocusNode stocksFocus=FocusNode();
  FocusNode priceFocus=FocusNode();
  FocusNode inQtyFocus=FocusNode();
  FocusNode outQtyFocus=FocusNode();
  FocusNode discountFocus=FocusNode();
  FocusNode descriptionEnFocus=FocusNode();
  FocusNode descriptionArFocus=FocusNode();
  FocusNode barCodeFocus=FocusNode();

  DateTime ? strDateDis;

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).removeProductImage();
    BlocProvider.of<BasicCubit>(context).getCategory();
    BlocProvider.of<BasicCubit>(context).getBrand();
    descriptionEnController.text=' ';
    descriptionArController.text=' ';

    if(widget.isEdit){
      BlocProvider.of<BasicCubit>(context).getSubCategoryByCategory(categoryId: widget.productModel.categoryId.toString()??'');
      titleArController.text= widget.productModel.nameAr??'';
      titleEnController.text= widget.productModel.nameEn??'';
      unitCostController.text= widget.productModel.unitCost??'';
      stocksController.text= (widget.productModel.stocks??0).toString();
      priceController.text= (widget.productModel.price??'').toString();
      outQtyController.text= (widget.productModel.outQty??0).toString();
      inQtyController.text= (widget.productModel.inQty??0).toString();
      discountStartController.text= widget.productModel.discountStart??'';
      discountEndController.text= widget.productModel.discountEnd??'';
      discountController.text= (widget.productModel.discount??0)!=0 ?widget.productModel.discount.toString() :'';
      descriptionEnController.text= widget.productModel.descriptionEn??' ';
      descriptionArController.text= widget.productModel.descriptionAr??' ';
      barCodeController.text= widget.productModel.barCode??'';
      idBrand = widget.productModel.brandId.toString();
      idCategory = widget.productModel.categoryId.toString();
      idSubCategory = widget.productModel.subCategoryId.toString()??'';
    }
    super.initState();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text(widget.isEdit ?'Update Product' :'Add Product'),
      ),
      body: BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit=BasicCubit.get(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(SizeData.s20),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: kForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      width: Unit(context).getWidthSize*0.27,
                      height: Unit(context).getWidthSize*0.27,
                      child: Stack(
                        children: [
                          Container(
                            width: Unit(context).getWidthSize*0.25,
                            height: Unit(context).getWidthSize*0.26,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: ColorData.gray6Color
                                )
                            ),
                            child:

                            cubit.productImage==null?
                            widget.isEdit?
                            CacheImageCustom(image: '${ConstantData.baseImage}${widget.productModel.productImg??''}',)

                                :Center(
                              child: Icon(Icons.image_aspect_ratio_rounded,size: SizeData.s30),
                            )
                                : Image.file(cubit.productImage!,fit: BoxFit.fill,
                            ),
                          ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: ()async{
                                XFile? picked=await ImagePicker().pickImage(source: ImageSource.gallery,maxHeight: 1080,maxWidth: 1080);
                                if(picked !=null){
                                  cubit.selectProductImage(File(picked.path));
                                }
                              },
                              child: Container(
                                height: Unit(context).getWidthSize*0.08,
                                width: Unit(context).getWidthSize*0.08,
                                decoration:BoxDecoration(
                                  color: ColorData.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child:Center(
                                  child:Icon(cubit.productImage == null ? Icons.add : Icons.edit,color: ColorData.whiteColor),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: SizeData.s20,),
                  Text('Arabic Title',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleArController,
                    focusNode: titleArFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(titleEnFocus),
                    inputType: TextInputType.text,
                    labelText:'Arabic Title',
                  ),
                  SizedBox(height: SizeData.s15,),
                  Text('English Title',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: titleEnController,
                    focusNode: titleEnFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(descriptionArFocus),
                    inputType: TextInputType.text,
                    labelText: 'English Title',
                  ),

               /*   SizedBox(height: SizeData.s15,),
                  Text('Arabic Description',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: descriptionArController,
                    focusNode: descriptionArFocus,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(descriptionEnFocus),
                    inputType: TextInputType.text,
                    mixLine: 4,
                    labelText: 'Arabic Description',
                    validator: (val){
                      return null;
                    },
                  ),
                  SizedBox(height: SizeData.s15,),
                  Text('English Description',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: descriptionEnController,
                    focusNode: descriptionEnFocus,
                    mixLine: 4,
                    onEditingComplete: ()=>FocusScope.of(context).requestFocus(unitCostFocus),
                    inputType: TextInputType.text,
                    labelText: 'English Description',
                    validator: (val){
                      return null;
                    },
                  ),
                  */

                  SizedBox(height: SizeData.s15,),


                  (widget.isEdit)?
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Divider(color: ColorData.blackColor,thickness: 2),
                      Text('Prices',style: Styles.textStyle70.copyWith(
                          fontSize: Unit(context).getWidthSize*0.05,
                          color: ColorData.primaryColor,
                          fontWeight: FontWeightStyles.bold
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                     /* Text('Unit Cost',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      InputTextCustom(
                        controller: unitCostController,
                        focusNode: unitCostFocus,
                        enabled: false,
                        onEditingComplete: ()=>FocusScope.of(context).requestFocus(priceFocus),
                        inputType: TextInputType.number,
                        labelText:'Unit Cost',
                      ),
                      SizedBox(height: SizeData.s15,),*/
                      Text('Price',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      InputTextCustom(
                        controller: priceController,
                        focusNode: priceFocus,
                        onEditingComplete: ()=>FocusScope.of(context).requestFocus(discountFocus),
                        inputType: TextInputType.number,
                        labelText:'Price',
                      ),
                      SizedBox(height: SizeData.s15,),
                      Text('Discount',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      InputTextCustom(
                        controller: discountController,
                        focusNode: discountFocus,
                        inputType: TextInputType.number,
                        labelText:'Discount',
                        validator: (val){
                          return null;
                        },
                      ),
                      SizedBox(height: SizeData.s15,),
                      Text('Start Date Discount',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: (){
                                showDatePicker(context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime.now(),
                                    builder: (context,child){
                                      return Theme(
                                        data: Theme.of(context).copyWith(
                                          colorScheme: ColorScheme.light(
                                            primary: ColorData.primaryColor, // header background color
                                            onPrimary:ColorData.whiteColor, // header text color
                                            onSurface: ColorData.primaryColor, // body text color
                                          ),
                                          textButtonTheme: TextButtonThemeData(
                                            style: TextButton.styleFrom(
                                              foregroundColor: ColorData.primaryColor, // button text color
                                            ),
                                          ),
                                        ),
                                        child: child!,
                                      );
                                    },

                                    lastDate: DateTime(2030))
                                    .then((value){
                                  if(value!=null){
                                    discountStartController.text = DateFormat('yyyy-MM-dd').format(value);
                                    strDateDis = value.add(const Duration(days: 1));
                                  }
                                });
                              },
                              child: InputTextCustom(
                                controller: discountStartController,
                                enabled: false,
                                inputType: TextInputType.number,
                                labelText:'Start Date Discount',
                                validator: (val){
                                  if(discountController.text.isNotEmpty){
                                    if(val!.isEmpty){
                                      return 'Please Enter The Start Date Discount';
                                    }
                                  }else{
                                    return null;
                                  }

                                },
                              ),
                            ),
                          ),
                          SizedBox(width: SizeData.s10,),
                          InkWell(
                            onTap: (){
                              discountStartController.clear();
                            },
                              child: Icon(Icons.clear,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08,))
                        ],
                      ),
                      SizedBox(height: SizeData.s15,),
                      Text('End Date Discount',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: (){
                                if(discountStartController.text.isNotEmpty){
                                  showDatePicker(context: context,
                                      initialDate: strDateDis!,
                                      firstDate: strDateDis!,
                                      builder: (context,child){
                                        return Theme(
                                          data: Theme.of(context).copyWith(
                                            colorScheme: ColorScheme.light(
                                              primary: ColorData.primaryColor, // header background color
                                              onPrimary:ColorData.whiteColor, // header text color
                                              onSurface: ColorData.primaryColor, // body text color
                                            ),
                                            textButtonTheme: TextButtonThemeData(
                                              style: TextButton.styleFrom(
                                                foregroundColor: ColorData.primaryColor, // button text color
                                              ),
                                            ),
                                          ),
                                          child: child!,
                                        );
                                      },
                                      lastDate: DateTime(2030))
                                      .then((value){
                                    if(value!=null){
                                      discountEndController.text = DateFormat('yyyy-MM-dd').format(value);
                                    }
                                  });
                                }

                              },
                              child: InputTextCustom(
                                controller: discountEndController,
                                enabled: false,
                                inputType: TextInputType.number,
                                labelText:'End Date Discount',
                                validator: (val){
                                  if(discountController.text.isNotEmpty){
                                    if(val!.isEmpty){
                                      return 'Please Enter The End Date Discount';
                                    }
                                  }else{
                                    return null;
                                  }
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: SizeData.s10,),
                          InkWell(
                              onTap: (){
                                discountEndController.clear();
                              },
                              child: Icon(Icons.clear,color: ColorData.primaryColor,size: Unit(context).getWidthSize*0.08,))
                        ],
                      ),
                      SizedBox(height: SizeData.s15,),

                      Divider(color: ColorData.blackColor,thickness: 2),
                      /*Text('Qty',style: Styles.textStyle70.copyWith(
                          fontSize: Unit(context).getWidthSize*0.05,
                          color: ColorData.primaryColor,
                          fontWeight: FontWeightStyles.bold
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      Text('Stock',style: Styles.textStyle16.copyWith(
                        fontSize: Unit(context).getWidthSize*0.032,
                        color: ColorData.blackColor,
                        //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                      ),),
                      SizedBox(height: SizeData.s10,),
                      InputTextCustom(
                        controller: stocksController,
                        focusNode: stocksFocus,
                        onEditingComplete: ()=>FocusScope.of(context).requestFocus(inQtyFocus),
                        inputType: TextInputType.number,
                        labelText:'Stock',
                      ),
                      SizedBox(height: SizeData.s15,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('In Qty',style: Styles.textStyle16.copyWith(
                                  fontSize: Unit(context).getWidthSize*0.032,
                                  color: ColorData.blackColor,
                                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                ),),
                                SizedBox(height: SizeData.s10,),
                                InputTextCustom(
                                  controller: inQtyController,
                                  focusNode: inQtyFocus,
                                  inputType: TextInputType.number,
                                  onEditingComplete: ()=>FocusScope.of(context).requestFocus(outQtyFocus),
                                  labelText:'In Qty',
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: SizeData.s15,),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Out Qty',style: Styles.textStyle16.copyWith(
                                  fontSize: Unit(context).getWidthSize*0.032,
                                  color: ColorData.blackColor,
                                  //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                                ),),
                                SizedBox(height: SizeData.s10,),
                                InputTextCustom(
                                  controller: outQtyController,
                                  focusNode: outQtyFocus,
                                  inputType: TextInputType.number,
                                  onEditingComplete: ()=>FocusScope.of(context).requestFocus(outQtyFocus),
                                  labelText:'Out Qty',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: SizeData.s15,),*/
                    ],
                  ):Container(),




                  Text('Barcode',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: InputTextCustom(
                          controller: barCodeController,
                          focusNode: barCodeFocus,
                          inputType: TextInputType.number,
                          labelText:'Barcode',
                        ),
                      ),
                      SizedBox(width: SizeData.s15,),
                      InkWell(
                        onTap: ()async{
                          var res = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SimpleBarcodeScannerPage(),
                              ));
                          setState(() {
                            if (res is String) {
                              barCodeController.text = res;
                            }
                          },);
                        },
                        child: Icon(IconlyLight.scan,color: ColorData.primaryColor,
                            size: Unit(context).getWidthSize*0.1,),
                      )
                    ],
                  ),

                  SizedBox(height: SizeData.s15,),
                  Divider(color: ColorData.blackColor,thickness: 2),
                  Text('Categories',style: Styles.textStyle70.copyWith(
                      fontSize: Unit(context).getWidthSize*0.05,
                      color: ColorData.primaryColor,
                      fontWeight: FontWeightStyles.bold
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  Text('Category',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetCategoryState)?
                  const LoadingAppCustom():
                  DropdownCustom(
                      value: idCategory,
                      items: [
                        ...cubit.categoryList.map((e){
                          return DropdownMenuItem(
                              value: e.id.toString(),
                              child: Text('${e.categoryNameEn} || ${e.categoryNameAr}',)
                          );}),
                      ],
                      onChanged: (val) {
                        idCategory = val.toString();
                        setState(() {});
                        cubit.getSubCategoryByCategory(
                            categoryId: val.toString());
                      }
                  ),

                  SizedBox(height: SizeData.s15,),
                  Text('Sub Category',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetSubCategoryState)?
                  const LoadingAppCustom():
                  DropdownCustom(
                      value: idSubCategory,
                      items: [
                        ...cubit.subcategoryList.map((e){
                          return DropdownMenuItem(
                              value: e.id.toString(),
                              child: Text('${e.categoryNameEn} || ${e.categoryNameAr}',)
                          );}),
                      ],
                      onChanged: (val){
                        idSubCategory= val.toString();
                        setState(() {});
                      }

                  ),

                  SizedBox(height: SizeData.s15,),
                  Text('Brand',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  (state is LeadingGetBrandState)?
                  const LoadingAppCustom():
                  DropdownCustom(
                      value: idBrand,
                      items: [
                        ...cubit.brandList.map((e){
                          return DropdownMenuItem(
                              value: e.id.toString(),
                              child: Text('${e.brandNameEn} || ${e.brandNameAr}',)
                          );}),
                      ],
                      onChanged: (val){
                        idBrand= val.toString();
                        setState(() {});
                      }

                  ),
                  SizedBox(height: SizeData.s10,),

                  (state is FliedAddProductsState)?
                  ((state.err??'') !='')?ErrorMsgCustom(msg: state.err??''):Container():Container(),


                  (state is FliedEditProductsState)?
                  ((state.err??'') !='')?ErrorMsgCustom(msg: state.err??''):Container():Container(),



                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddProductsState || state is LeadingEditProductsState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text: widget.isEdit ? 'Update Product': 'Add Product',
                      fct: (){
                        if(kForm.currentState!.validate()){
                          if( widget.isEdit){
                            print(discountEndController.text);
                            cubit.editProduct(
                              idProduct: widget.productModel.id.toString(),
                              titleAr: titleArController.text,
                              titleEn: titleEnController.text,
                              unitCost: unitCostController.text,
                              stocks: stocksController.text,
                              price: priceController.text,
                              outQty: outQtyController.text,
                              inQty: inQtyController.text,
                              discountStart: discountStartController.text,
                              discountEnd: discountEndController.text,
                              discount: discountController.text,
                              descriptionEn: descriptionEnController.text,
                              descriptionAr: descriptionArController.text,
                              barCode: barCodeController.text,
                              idBrand: idBrand!,
                              idCategory: idCategory!,
                              idSubCategory: idSubCategory!,
                              id: widget.id,
                              pageName:widget.pageName
                            );
                          }else{
                            if(cubit.productImage !=null){
                              cubit.addProduct(
                                  titleAr: titleArController.text,
                                  titleEn: titleEnController.text,
                                  unitCost: unitCostController.text,
                                  stocks: stocksController.text,
                                  price: priceController.text,
                                  outQty: outQtyController.text,
                                  inQty: inQtyController.text,
                                  discountStart: discountStartController.text,
                                  discountEnd: discountEndController.text,
                                  discount: discountController.text,
                                  descriptionEn: descriptionEnController.text,
                                  descriptionAr: descriptionArController.text,
                                  barCode: barCodeController.text,
                                  idBrand: idBrand!,
                                  idCategory: idCategory!,
                                  idSubCategory: idSubCategory!,
                              );
                            }else{
                              showErrorToast(context: context,msg: 'Please Select Image');
                            }
                          }
                        }
                      }),
                  SizedBox(height: SizeData.s20,),
                ],
              ),
            ),
          );
        },
        listener: (context,state){
          if(state is SuccessAddProductsState){
            Navigator.of(context).pop();
          }else if(state is ErrorAddProductsState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is SuccessEditProductsState){
            Navigator.of(context).pop();
          }else if(state is ErrorEditProductsState){
            showErrorToast(context: context,msg: 'Error Update');
          }
        },
      ),
    );
  }
}
