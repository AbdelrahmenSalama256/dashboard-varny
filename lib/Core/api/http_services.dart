
import 'dart:convert';
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:dasboard_varny/Core/unit/constant_data.dart';
import 'package:http/http.dart' as http;


class ApiService{

  static Future<dynamic> get({required Uri uri,Map<String,dynamic>? queryParams, Map<String,String>? headers})async{
    Map<String,String>? header={
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Accept-Language':SharedPreferencesServices.getDate(key: ConstantData.kLung)??ConstantData.kDefaultLung
    };
    header.addEntries(headers?.entries??{});

    http.Response response=await http.get(uri.replace(
        queryParameters: queryParams
    ),headers:header );
    if(response.statusCode==200){
      return jsonDecode(response.body);
    }else{
      throw Exception('statusCode = ${response.statusCode}');
    }
  }

  static Future<dynamic> post({required Uri uri, dynamic body, Map<String,String>? headers , Map<String,dynamic>? queryParams}) async {
    Map<String,String>? header={
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Accept-Language':SharedPreferencesServices.getDate(key: ConstantData.kLung)??ConstantData.kDefaultLung
    };
    header.addEntries(headers?.entries??{});
    http.Response response = await http.post(uri.replace(
        queryParameters: queryParams
    ), body: json.encode(body),headers:header );
    Map<String, dynamic> data = jsonDecode(response.body);
    return data;
  }

  static Future<dynamic> delete({required Uri uri, dynamic body,
    Map<String,String>? headers}) async {
    Map<String,String>? header={
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Accept-Language':SharedPreferencesServices.getDate(key: ConstantData.kLung)??ConstantData.kDefaultLung
    };
    header.addEntries(headers?.entries??{});
    http.Response response = await http.delete(uri, body: json.encode(body),headers:header );
    Map<String, dynamic> data = jsonDecode(response.body);
    return data;
  }

  static Future<dynamic> put(
      {required Uri uri,
        dynamic body,
        Map<String,String>? headers}) async {
    Map<String,String>? header={
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Accept-Language': SharedPreferencesServices.getDate(key: ConstantData.kLung)??ConstantData.kDefaultLung
    };
    header.addEntries(headers?.entries??{});
    http.Response response = await http.put(uri, body: json.encode(body),headers:header );
    Map<String, dynamic> data = jsonDecode(response.body);
    return data;
  }

  static Future<dynamic> patch(
      {required Uri uri,
        dynamic body,
        Map<String,String>? headers}) async {
    Map<String,String>? header={
      'Accept':'application/json',
      'Content-Type':'application/json',
      'Accept-Language': SharedPreferencesServices.getDate(key: ConstantData.kLung)??ConstantData.kDefaultLung
    };
    header.addEntries(headers?.entries??{});
    http.Response response = await http.patch(uri, body: json.encode(body),headers:header );
    Map<String, dynamic> data = jsonDecode(response.body);
    return data;
  }
}