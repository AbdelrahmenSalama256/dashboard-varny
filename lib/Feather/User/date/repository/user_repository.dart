
import 'package:dasboard_varny/Core/api/constant_api.dart';
import 'package:dasboard_varny/Core/api/http_services.dart';
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:dasboard_varny/Feather/User/date/model/policy_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/social_media_model.dart';
import 'package:dasboard_varny/Feather/User/date/model/time_model.dart';

class UserRepository{

  static Future login({required Map<String , String > body}) async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/login',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
    body: body);
    return data;
  }

  static Future logout() async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/logout',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  //--------------------SETTING-------------------

 static Future<List<PolicyModel>> getTermConditions() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/term-conditions',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<PolicyModel> policyList=[];
    for(int i=0; i < data['data'].length; i++){
      policyList.add(PolicyModel.jsonData(data['data'][i]));
    }
    return policyList;
  }

  static Future addTermConditions({required Map<String , dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/term-conditions',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteTermConditions({required String id}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/term-conditions/$id',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future editTermConditions({required String id ,required Map<String , dynamic> body }) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/term-conditions/$id',);
    Map<String, dynamic> data = await ApiService.put(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }


  static Future<List<PolicyModel>> getAboutWebsite() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/about-website',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<PolicyModel> policyList=[];
    for(int i=0; i < data['data'].length; i++){
      policyList.add(PolicyModel.jsonData(data['data'][i]));
    }
    return policyList;
  }

  static Future addAboutWebsite({required Map<String , dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/about-website',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future editAboutWebsite({required String id ,required Map<String , dynamic> body }) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/about-website/$id',);
    Map<String, dynamic> data = await ApiService.put(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteAboutWebsite({required String id}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/about-website/$id',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }


  static Future<List<SocialMediaModel>> getSocialMedia() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/social-media-dashboard',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<SocialMediaModel> socialList=[];
    for(int i=0; i < data['data'].length; i++){
      socialList.add(SocialMediaModel.jsonData(data['data'][i]));
    }
    return socialList;
  }

  static Future addSocialMedia({required Map<String , dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/social-media',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future editSocialMedia({required String id ,required Map<String , dynamic> body }) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/social-media/$id',);
    Map<String, dynamic> data = await ApiService.put(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteSocialMedia({required String id}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}settings/social-media/$id',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }

  static Future<List<TimeModel>> getTimesDate() async {
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/work-order-times',);
    Map<String, dynamic> data = await ApiService.get(uri: uri,);
    List<TimeModel> timesList=[];
    for(int i=0; i < data['data'].length; i++){
      timesList.add(TimeModel.jsonData(data['data'][i]));
    }
    return timesList;
  }

  static Future addTimes({required Map<String , dynamic> body}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/time/control-orders',);
    Map<String, dynamic> data = await ApiService.post(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    print(data);
    return data;
  }

  static Future editTimes({required String id ,required Map<String , dynamic> body }) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/time/control-orders/$id',);
    Map<String, dynamic> data = await ApiService.put(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        },body: body);
    return data;
  }

  static Future deleteTimes({required String id}) async {
    String token = SharedPreferencesServices.getDate(key: ConstantData.kToken)??'';
    final  uri = Uri.https(ConstantApi.nameDomain,'${ConstantApi.endPoint}admin/work-order-times/$id',);
    Map<String, dynamic> data = await ApiService.delete(uri: uri,
        headers: {
          'Authorization':'Bearer $token',
        });
    return data;
  }


}