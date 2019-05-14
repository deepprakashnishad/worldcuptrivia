import 'dart:core';

class Question{
  String _id;
  String _title;
  String _description;
  String _questionType;
  List<dynamic> _choices;
  List<dynamic> _rightAnswer;
  int _difficultyLevel;
  int _marks;

  Question(this._id,
      this._title,
      this._description,
      this._questionType,
      this._choices,
      this._difficultyLevel,
      this._marks
      );

  String get description {return _description;}

  set description(String value) {
    _description = value;
  }

  int get difficultyLevel => _difficultyLevel;

  set difficultyLevel(int value) {
    _difficultyLevel = value;
  }

  List<dynamic> get rightAnswer => _rightAnswer;

  set rightAnswer(List<dynamic> value) {
    _rightAnswer = value;
  }

  List<dynamic> get choices {return this._choices;}

  set choices(List<dynamic> value) {
    _choices = value;
  }

  String get questionType => _questionType;

  set questionType(String value) {
    _questionType = value;
  }

  String get title => _title;

  set title(String value) {
    _title = value;
  }

  String get id => _id;

  set id(String value) {
    _id = value;
  }

  int get marks => _marks;

  set marks(int value) {
    _marks = value;
  }

  Map<String, dynamic> toMap(){

    var map = Map<String, dynamic>();

    if(id != null){
      map['id'] = _id;
    }

    map['title'] = _title;
    map['description'] = _description;
    map['marks'] = _marks;
    map['questionType'] = _questionType;
    map['choices'] = _choices;
    map['difficultyLevel'] = _difficultyLevel;
    map['rightAnswer'] = _rightAnswer;

    return map;
  }

  // Extract a Note object from a Map object
  Question.fromMapObject(Map<String, dynamic> map){
    this._questionType = map['questionType'];
    this._description = map['description'];
    this._id = map['id'];
    this._title = map['title'];
    this._marks = map['marks'];
    this._choices = map['choices'];
    this._difficultyLevel = map['difficultyLevel'];
    this._rightAnswer = map['rightAnswer'];
  }
}