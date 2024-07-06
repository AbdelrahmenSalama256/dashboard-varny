
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

launchLink({required String link})async{
  try{
    await launch(link);
  }catch(e){
    debugPrint(e.toString());
  }
}
