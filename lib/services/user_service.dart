import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:global_configuration/global_configuration.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class UserService {
  GlobalConfiguration cfg = GlobalConfiguration();

  SharedPreferences prefs;

  static UserService _userService;

  UserService.createInstance();

  factory UserService() {
    if (_userService == null) {
      _userService = UserService.createInstance();
    }
    return _userService;
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    Map<String, dynamic> map = new Map();
    String url = cfg.getString("FCMToken");
    final response = await http.post(
            "${cfg.getString("baseurl")}?A=${cfg.getString("app_name")}&U=${username}&F=${cfg.getString("FCMToken")}&P=$password");
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  Future<Map<String, dynamic>> loginWithSocialAccount(String username) async {
    Map<String, dynamic> map = new Map();
    String url = cfg.getString("FCMToken");
    final response = await http.post(
        "${cfg.getString("baseurl")}?A=${cfg.getString("app_name")}&U=${username}&F=${cfg.getString("FCMToken")}");
    /*, headers: {'Authorization': basicAuth}*/
    /*if(response.statusCode==200) {
      saveLoginDetails(response.body);
    }*/
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  register(String address, String password, String name, String mobile, String email) async{
    Map<String, dynamic> map = new Map();
    map['statusCode'] = 202;
    map['body'] = "";
    return map;
    //Todo Remove above code once api is ready
    final response = await http.get("${cfg.getString("baseurl")}?A=${cfg.getString("app_name")}"
        "&U=${email}&P=${password}&N=${name}&S=${address}&M=${mobile}");

    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  Future<Map<String, dynamic>> requestPasswordResetEmail(String username) async{
    Map<String, dynamic> map = new Map();

    String url = cfg.getString("baseurl")+ "/S1004.php?A="
        +cfg.getString("application_name")+"/U=$username";

    final response = await http.get(url);
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  Future<Map<String, dynamic>> generateSMSForCodeVerification(String username) async{
    Map<String, dynamic> map = new Map();
    map['statusCode'] = 202;

    return map;
    String url = cfg.getString("baseurl")+ "/S1003.php?A="
        +cfg.getString("application_name")+"/U=$username";

    final response = await http.get(url);
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }
  
  saveLoginDetails(String responseStr) async{
    dynamic jsonResponse = json.decode(responseStr);
    jsonResponse = jsonResponse['Data'][0];
    try{
      prefs = await SharedPreferences.getInstance();
      prefs.setString("id", jsonResponse['usernum']);
      prefs.setString("name", jsonResponse['name']);
      prefs.setString("gender", jsonResponse['gender']);
      prefs.setString("address", jsonResponse['address']);
      prefs.setString("mobile", jsonResponse['mobilenum']);
      prefs.setString("avatar", jsonResponse['avatar']);
      prefs.setString("profilepic", jsonResponse['profilepic']);
      prefs.setString("email", jsonResponse['email']);
      prefs.setString("status", jsonResponse['status']);
    }catch(ex){
      debugPrint(ex.toString());
    }
    printLoginDetails();
  }

  printLoginDetails(){
     debugPrint("UserId: "+prefs.getString('id'));
     debugPrint("Token: "+prefs.getString('token'));
  }

  getFacebookProfile(String token) async{
    final graphResponse = await http.get(
        'https://graph.facebook.com/v2.12/me?fields=name,first_name,last_name,email&access_token=${token}');
    return graphResponse;
  }
}
