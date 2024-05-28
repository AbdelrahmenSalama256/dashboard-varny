
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Feather/User/date/model/error_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/login_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/policy_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/social_media_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/time_model.dart';
import 'package:dasboard_varny/Feather/User/date/repository/user_repository.dart';
import 'package:dasboard_varny/Feather/User/presentation/manager/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserCubit extends Cubit<UserState> {

  UserCubit() : super(AppInitialState());

  static UserCubit get(context) => BlocProvider.of(context);


  bool obscureText=true;
  void changeShowPassword(){
    obscureText=!obscureText;
    emit(AnyUserState());
  }

  LoginModel ? loginModel;
  ErrorModel ? errorModel;
  void login({required String email,required String password}){
    emit(LoadingLoginState());
    Map<String , String > body = {
      'email':email,
      'password':password
    };
    UserRepository.login(body:body).
    then((value){
      if(value['success']??false){
        loginModel = LoginModel.jsonData(value);
        SharedPreferencesServices.setDate(key: ConstantData.kToken, value: loginModel?.token??'');
        SharedPreferencesServices.setDate(key: ConstantData.kLogin, value: true);
        emit(SuccessLoginState());
        debugPrint('Success Login');
      }else{
        emit(FailedLoginState(value['error']['message'].toString()));
      }
    }).onError((error, stackTrace){
      debugPrint('Error Login ${error.toString()}');
      emit(ErrorLoginState());
    });
  }

  void logout(){
    emit(LoadingLogoutState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.logout(token: token).
    then((value){
      if(value['success']??false){
        SharedPreferencesServices.removeDate(key: ConstantData.kLogin);
        SharedPreferencesServices.removeDate(key: ConstantData.kToken);
        emit(SuccessLogoutState(msg: value['message']??false));
        debugPrint('Success Logout');
      }else{
        debugPrint('Filed  Logout');
        SharedPreferencesServices.removeDate(key: ConstantData.kLogin);
        SharedPreferencesServices.removeDate(key: ConstantData.kToken);
        emit(ErrorLogoutState());
      }
    }).onError((error, stackTrace){
      SharedPreferencesServices.removeDate(key: ConstantData.kLogin);
      SharedPreferencesServices.removeDate(key: ConstantData.kToken);
      debugPrint('Error  Logout ${error.toString()}');
      emit(ErrorLogoutState());
    });
  }

  //--------------------SETTING-------------------

 List<PolicyModel> policyList=[];
  void getTermConditions(){
    emit(LoadingGetPolicyState());
    policyList=[];
    UserRepository.getTermConditions().
    then((value){
      policyList = value;
      emit(SuccessGetPolicyState());
      debugPrint('Success Get Term Conditions');
    }).onError((error, stackTrace){
      debugPrint('Error Get Term Conditions ${error.toString()}');
      emit(ErrorGetPolicyState());
    });
  }

  void addTermConditions({required String titleAr,required String titleEn,required String contactAr, required String contactEn}){
    emit(LoadingAddPolicyState());
    Map<String , String > body = {
      'title_ar':titleAr,
      'title':titleEn,
      'content_ar':contactAr,
      'content':contactEn,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.addTermConditions(body:body,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddPolicyState());
        debugPrint('Success Add Policy');
        getTermConditions();
      }else{
        debugPrint('Error Add Policy');
        emit(ErrorAddPolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Policy ${error.toString()}');
      emit(ErrorAddPolicyState());
    });
  }

  void editTermConditions({required String titleAr,required String titleEn,required String contactAr, required String contactEn , required String id}){
    emit(LoadingEditPolicyState());
    Map<String , String > body = {
      'title_ar':titleAr,
      'title':titleEn,
      'content_ar':contactAr,
      'content':contactEn,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.editTermConditions(body:body,token: token,id: id).
    then((value){
      if(value['success']??false){
        emit(SuccessEditPolicyState());
        debugPrint('Success Edit Policy');
        getTermConditions();
      }else{
        debugPrint('Error Edit Policy');
        emit(ErrorEditPolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Policy ${error.toString()}');
      emit(ErrorEditPolicyState());
    });
  }

  void deleteTermConditions({required String id,}){
    emit(LoadingDeletePolicyState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.deleteTermConditions(id:id,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddPolicyState());
        debugPrint('Success Delete Policy');
        getTermConditions();
      }else{
        debugPrint('Error Delete Policy');
        emit(ErrorDeletePolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Policy ${error.toString()}');
      emit(ErrorDeletePolicyState());
    });
  }

  void getAboutWebsite(){
    emit(LoadingGetPolicyState());
    policyList=[];
    UserRepository.getAboutWebsite().
    then((value){
      policyList = value;
      emit(SuccessGetPolicyState());
      debugPrint('Success Get About Website');
    }).onError((error, stackTrace){
      debugPrint('Error Get About Website ${error.toString()}');
      emit(ErrorGetPolicyState());
    });
  }

  void addAboutWebsite({required String titleAr,required String titleEn,required String contactAr, required String contactEn}){
    emit(LoadingAddPolicyState());
    Map<String , String > body = {
      'title_ar':titleAr,
      'title':titleEn,
      'content_ar':contactAr,
      'content':contactEn,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.addAboutWebsite(body:body,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddPolicyState());
        debugPrint('Success Add About Website');
        getAboutWebsite();
      }else{
        debugPrint('Error Add About Website');
        emit(ErrorAddPolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add About Website ${error.toString()}');
      emit(ErrorAddPolicyState());
    });
  }

  void editAboutWebsite({required String titleAr,required String titleEn,required String contactAr, required String contactEn , required String id}){
    emit(LoadingEditPolicyState());
    Map<String , String > body = {
      'title_ar':titleAr,
      'title':titleEn,
      'content_ar':contactAr,
      'content':contactEn,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.editAboutWebsite(body:body,token: token,id: id).
    then((value){
      if(value['success']??false){
        emit(SuccessEditPolicyState());
        debugPrint('Success About Website');
        getAboutWebsite();
      }else{
        debugPrint('Error About Website');
        emit(ErrorEditPolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error About Website ${error.toString()}');
      emit(ErrorEditPolicyState());
    });
  }

  void deleteAboutWebsite({required String id,}){
    emit(LoadingDeletePolicyState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.deleteAboutWebsite(id:id,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddPolicyState());
        debugPrint('Success Delete About Website');
        getAboutWebsite();
      }else{
        debugPrint('Error Delete About Website');
        emit(ErrorDeletePolicyState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete About Website ${error.toString()}');
      emit(ErrorDeletePolicyState());
    });
  }

  List<SocialMediaModel> socialMediaModel=[];
  void getSocialMedia(){
      emit(LoadingGetSocialMediaState());
      socialMediaModel=[];
      UserRepository.getSocialMedia().
      then((value){
        socialMediaModel = value;
        emit(SuccessGetSocialMediaState());
        debugPrint('Success Get Social Media');
      }).onError((error, stackTrace){
        debugPrint('Error Get Social Media ${error.toString()}');
        emit(ErrorGetSocialMediaState());
      });
  }

  void addSocialMedia({required String name,required String link,}){
    emit(LoadingAddSocialMediaState());
    Map<String , String > body = {
      'platform':name,
      'link':link,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.addSocialMedia(body:body,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddSocialMediaState());
        debugPrint('Success Add Social Media');
        getSocialMedia();
      }else{
        debugPrint('Error Add Social Media');
        emit(ErrorAddSocialMediaState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Social Media ${error.toString()}');
      emit(ErrorAddSocialMediaState());
    });
  }

  void editSocialMedia({required String name,required String link,required String id}){
    emit(LoadingEditSocialMediaState());
    Map<String , String > body = {
      'platform':name,
      'link':link,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.editSocialMedia(body:body,token: token,id: id).
    then((value){
      if(value['success']??false){
        emit(SuccessEditSocialMediaState());
        debugPrint('Success Edit Social Media');
        getSocialMedia();
      }else{
        debugPrint('Error Edit Social Media');
        emit(ErrorEditSocialMediaState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Social Media ${error.toString()}');
      emit(ErrorEditSocialMediaState());
    });
  }

  void deleteSocialMedia({required String id,}){
    emit(LoadingDeleteSocialMediaState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.deleteSocialMedia(id:id,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddSocialMediaState());
        debugPrint('Success Delete Social Media');
        getSocialMedia();
      }else{
        debugPrint('Error Delete Social Media');
        emit(ErrorDeleteSocialMediaState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Social Media ${error.toString()}');
      emit(ErrorDeleteSocialMediaState());
    });
  }

  List<TimeModel> timeList=[];
  void getTimes(){
    emit(LoadingGetTimesState());
    timeList=[];
    UserRepository.getTimesDate().
    then((value){
      timeList = value;
      emit(SuccessGetTimesState());
      debugPrint('Success Get Times');
    }).onError((error, stackTrace){
      debugPrint('Error Get Times ${error.toString()}');
      emit(ErrorGetTimesState());
    });
  }

  void addTimes({required String openTime,required String closeTime,}){
    emit(LoadingAddTimesState());
    Map<String , String > body = {
      'open_time':openTime,
      'close_time':closeTime,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.addTimes(body:body,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessAddTimesState());
        debugPrint('Success Add Times');
      }else{
        debugPrint('Error Add Times');
        emit(ErrorAddTimesState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Add Times ${error.toString()}');
      emit(ErrorAddTimesState());
    });
  }

  void editTimes({required String openTime,required String closeTime,required String id}){
    emit(LoadingEditTimesState());
    Map<String , String > body = {
      'open_time':openTime,
      'close_time':closeTime,
    };
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.editTimes(body:body,token: token,id: id).
    then((value){
      if(value['success']??false){
        emit(SuccessEditTimesState());
        debugPrint('Success Edit Times');
        getTimes();
      }else{
        debugPrint('Error Edit Times');
        emit(ErrorEditTimesState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Edit Times ${error.toString()}');
      emit(ErrorEditTimesState());
    });
  }

  void deleteTimes({required String id,}){
    emit(LoadingDeleteTimesState());
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    UserRepository.deleteTimes(id:id,token: token).
    then((value){
      if(value['success']??false){
        emit(SuccessDeleteTimesState());
        timeList=[];
        debugPrint('Success Delete Times');
      }else{
        debugPrint('Error Delete Times');
        emit(ErrorDeleteTimesState());
      }
    }).onError((error, stackTrace){
      debugPrint('Error Delete Times ${error.toString()}');
      emit(ErrorDeleteTimesState());
    });
  }


}