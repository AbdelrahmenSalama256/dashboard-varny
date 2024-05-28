
import 'dart:io';
import 'package:dasboard_varny/Core/function/show_dialog.dart';
import 'package:dasboard_varny/Core/helper/cache_image.dart';
import 'package:dasboard_varny/Core/helper/loading_app_custom.dart';
import 'package:dasboard_varny/Core/unit/color_data.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Core/unit/size_data.dart';
import 'package:dasboard_varny/Core/unit/unit.dart';
import 'package:dasboard_varny/Core/widget/main_button_custom.dart';
import 'package:dasboard_varny/Core/widget/total_custom.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_cubit.dart';
import 'package:dasboard_varny/Feather/basic/presentation/manager/basic_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class BannerView extends StatefulWidget {
  const BannerView({Key? key}) : super(key: key);

  @override
  State<BannerView> createState() => _BannerViewState();
}

class _BannerViewState extends State<BannerView> {

  @override
  void initState() {
    BlocProvider.of<BasicCubit>(context).getBanner();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height =Unit(context).getHeightSize*0.25;
    return  BlocConsumer<BasicCubit,BasicState>(
        builder: (context,state){
          var cubit = BasicCubit.get(context);
          return Scaffold(
            backgroundColor: ColorData.whiteColor,
            appBar: AppBar(
              title: const Text('Banner'),
              actions: [
                InkWell(
                    onTap: (){
                      cubit.changeStateAddBanner();
                    },
                    child: Icon(cubit.stateAddBanner ? Icons.remove : Icons.add)),
                SizedBox(width: SizeData.s20,)
              ],
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                cubit.stateAddBanner ? Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 10),
                      child: Column(
                        children: [
                          Center(
                            child: Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: height,
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          color: ColorData.gray6Color
                                      )
                                  ),
                                  child: cubit.bannerImage==null?
                                  Center(
                                    child: Icon(Icons.image_aspect_ratio_rounded,size: SizeData.s30),
                                  ):
                                  Image.file(cubit.bannerImage!,fit: BoxFit.fill,
                                      width: double.infinity,
                                      height: height),
                                ),

                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: InkWell(
                                      onTap: ()async{
                                        XFile? picked=await ImagePicker().pickImage(source: ImageSource.gallery,maxHeight: 1080,maxWidth: 1080);
                                        if(picked !=null){
                                          cubit.selectBannerImage(File(picked.path));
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
                                          child:Icon(cubit.bannerImage == null ? Icons.add : Icons.edit,color: ColorData.whiteColor),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(height: SizeData.s10,),
                          (state is LeadingAddBannerState)?
                          const LoadingAppCustom():
                          MainButtonCustom(text: 'Add Banner',
                            fct: cubit.bannerImage ==null? null : (){
                              cubit.addBanner();
                            },),
                          SizedBox(height: SizeData.s10,),
                        ],
                      ),
                    ),
                    Divider(color: ColorData.blackColor,indent: 2),
                  ],
                ):Container(),


                SizedBox(height: SizeData.s10,),
                TotalCustom(total: cubit.bannerList.length),

                Expanded(child:
                (state is LeadingGetBannerState || state is LeadingAddBannerState)?
                const LoadingAppCustom():
                ListView.builder(
                  padding: EdgeInsets.zero,
                    physics: const BouncingScrollPhysics(),
                    itemCount: cubit.bannerList.length,
                    itemBuilder: (context,index){
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: SizeData.s5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CacheImageCustom(image: '${ConstantData.baseImage}${cubit.bannerList[index].image??''}',
                                height: height,
                                width: double.infinity,),
                              SizedBox(height: SizeData.s10,),
                              (state is LeadingDeleteBannerState)?
                              const LoadingAppCustom():MainButtonCustom(text: 'Delete',
                                fct: (){
                                  showDialog(context: context,
                                      barrierDismissible: false,
                                      builder: (context){
                                        return Dialogs.showDefaultDialog(
                                            title: 'Delete Banner',
                                            context: context,
                                            subTitle: 'You Sure Delete Banner',
                                            fun: (){
                                              cubit.deleteBanner(idBanner: cubit.bannerList[index].id.toString());
                                              Navigator.pop(context);
                                            });
                                      });
                                },),
                              SizedBox(height: SizeData.s10,),
                            ],
                          ),
                        ),
                        Divider(color: ColorData.blackColor),
                      ],
                    ),
                  );
                }))


              ],
            ),
          );
        },
        listener: (context,state){

        });
  }
}
