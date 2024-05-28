

import 'package:dasboard_varny/Core/helper/error_app_custom.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/styles.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/input_text_custom.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Feather/Accounts/data/model/vendor_model.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_cubit.dart';
import 'package:dasboard_varny/Feather/Accounts/presentation/manager/accounts_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddVendorView extends StatefulWidget {
  final VendorModel vendorModel;
  final bool isEdit;
  const AddVendorView({Key? key, required this.vendorModel, required this.isEdit,}) : super(key: key);

  @override
  State<AddVendorView> createState() => _AddVendorViewState();
}

class _AddVendorViewState extends State<AddVendorView> {

  GlobalKey<FormState> kForm=GlobalKey<FormState>();
  final TextEditingController nameController=TextEditingController();
  final TextEditingController contactPersonController=TextEditingController();
  final TextEditingController phoneNumberController=TextEditingController();

  @override
  void initState() {
    if(widget.isEdit){
      nameController.text = widget.vendorModel.name??'';
      contactPersonController.text = widget.vendorModel.contactPerson??'';
      phoneNumberController.text = widget.vendorModel.phoneNumber??'';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorData.whiteColor,
      appBar: AppBar(
        title: Text((widget.isEdit ?'Update Vendor' :'Add Vendor')),
      ),
      body: BlocConsumer<AccountsCubit,AccountsState>(
        builder: (context,state){
          var cubit=AccountsCubit.get(context);
          return SingleChildScrollView(
            padding: EdgeInsets.all(SizeData.s20),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: kForm,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: SizeData.s20,),

                  Text('Name',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: nameController,
                    inputType: TextInputType.text,
                    labelText:'Name',
                  ),
                  SizedBox(height: SizeData.s15,),

                  Text('Contact Person',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: contactPersonController,
                    inputType: TextInputType.text,
                    labelText:'Contact Person',
                  ),

                  SizedBox(height: SizeData.s15,),

                  Text('Phone',style: Styles.textStyle16.copyWith(
                    fontSize: Unit(context).getWidthSize*0.032,
                    color: ColorData.blackColor,
                    //fontFamily: context.locale==const Locale('ar')?Styles.fontFamily2:Styles.fontFamily
                  ),),
                  SizedBox(height: SizeData.s10,),
                  InputTextCustom(
                    controller: phoneNumberController,
                    inputType: TextInputType.number,
                    labelText:'Phone',
                  ),


                  SizedBox(height: SizeData.s20,),
                  (state is LeadingAddVendorState || state is LeadingEditVendorState)?
                  const LoadingAppCustom():
                  MainButtonCustom(text:widget.isEdit ? 'Update Vendor': 'Add Vendor',
                      fct: (){
                        if(kForm.currentState!.validate()){
                          if( widget.isEdit){
                            cubit.editVendor(
                                  idVendor: widget.vendorModel.id.toString(),
                                  name: nameController.text,
                                  contactPerson: contactPersonController.text,
                                  phoneNumber: phoneNumberController.text,
                            );
                          }else{
                            cubit.addVendor(
                                name: nameController.text,
                                contactPerson: contactPersonController.text,
                                phoneNumber: phoneNumberController.text,
                            );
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
          if(state is SuccessAddVendorState){
            Navigator.of(context).pop();
          }else if(state is SuccessEditVendorState){
            Navigator.of(context).pop();
          }
          else if(state is ErrorAddVendorState){
            showErrorToast(context: context,msg: 'Error Upload');
          }else if(state is ErrorEditVendorState){
            showErrorToast(context: context,msg: 'Error Update');
          }
        },
      ),
    );
  }
}
