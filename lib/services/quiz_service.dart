import 'dart:convert';
import 'dart:core';
import 'package:global_configuration/global_configuration.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

class QuizService{
  GlobalConfiguration cfg = GlobalConfiguration();

  SharedPreferences prefs;

  static const int _LIMIT=5;

  static QuizService _quizService;

  QuizService.createInstance();

  factory QuizService() {
    if (_quizService == null) {
      _quizService = QuizService.createInstance();
    }
    return _quizService;
  }

  String _getQuizUrl(){
    return cfg.getString("baseurl") + "/Question/Quiz";
  }

  String _getRecentQuestionUrl(int offset, int limit){
    return cfg.getString("baseurl") + "/Question/recentlyAdded?limit=$limit&offset=$offset";
  }

  String _getUnansweredQuestionUrl(int offset, int limit){
    return cfg.getString("baseurl") + "/Question/getUnansweredQuestions?limit=$limit&offset=$offset";
  }

  Future<Map<String, dynamic>> getQuestions(
    int offset,
    {
      int limit =_LIMIT,
      String type = "unanswered"
    }
  ) async {
    String url;
    switch(type){
      case "recent": url = this._getRecentQuestionUrl(offset, limit);
        break;
      default: url = this._getUnansweredQuestionUrl(offset, limit);
    }

    Map<String, dynamic> map = new Map();
    final response = await http.get(url);
    map["statusCode"] = response.statusCode;
    map['response'] = response.body;
    return map;
  }

  Future<Map<String, dynamic>> submitUserResponse(Map<String, List<String>> userResponse) async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    Map<String, dynamic> map = new Map();
    if(prefs.containsKey("token")){
      final response  = await http.post(
        this._getQuizUrl() + "/submitAnswers",
        headers: {'Authorization': "Bearer "+prefs.getString("token")},
        body: json.encode(userResponse)
      );

      map['statusCode'] = response.statusCode;
      map['body'] = response.body;
    }
    return map;
  }
}