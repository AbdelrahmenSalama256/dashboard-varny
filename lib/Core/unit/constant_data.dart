
import 'package:dasboard_varny/Core/helper/shared_pref_services.dart';
import 'package:flutter/material.dart';

class ConstantData{
  static String kLung='Lung';
  static String kDefaultLung='en';
  static String kToken='kToken';
  static String kLogin='kLogin';
  static String baseImage='https://alsouqalyoum.com/varny-cli.alsouqalyoum.com/storage/app/public/';
  static String pathReportPdf='https://alsouqalyoum.com/varny-cli.alsouqalyoum.com/storage/app/';

  static List<String> listFlitter=['today','yesterday','last_week','last_month','custom'];

  static Map<String,String> header = {
    'Accept':'application/json',
    'Content-Type':'application/json',
    'Accept-Language':SharedPreferencesServices.getDate(key: ConstantData.kLung)??'ar',
    'Authorization':'Bearer ${SharedPreferencesServices.getDate(key: ConstantData.kToken)??''}',
  };


}


