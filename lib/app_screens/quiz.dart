import 'dart:convert';

import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/material.dart';
import 'package:world_cup_trivia/models/question.dart';
import 'package:world_cup_trivia/services/quiz_service.dart';


class Quiz extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz>{

  List<Question> questionList;
  String _selectedValue;

  int count=0, perPage=10, present=0;

  PageController pageController = new PageController();

  Map<String, List<String>> guesses = new Map<String, List<String>>();
  List<String> currentGuess = new List<String>();
  List<bool> _isSelected = new List<bool>.filled(100, false, growable: true);
  TextEditingController answerController = new TextEditingController();

  @override
  Widget build(BuildContext context) {
    if(questionList == null){
      questionList = List<Question>();
      fetchQuestions();
    }

    return Scaffold(
      appBar: AppBar(title: Text("Quiz"),),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: PageView.builder(
          controller: pageController,
          itemBuilder: (context, position){
            return _buildPage(position);
          },
          itemCount: questionList.length,
        ),
      ),
    );
  }

  _buildPage(int position){
    Question question = this.questionList[position];
    if(position >= this.questionList.length-3){
      fetchQuestions();
    }
    String data = question.marks.toString()+" Mark";
    if(question.marks>1){
      data = data+"s";
    }
    return Container(
      child: ListView(
        children: <Widget>[
          Html(
            useRichText: true,
            defaultTextStyle: TextStyle(
              fontSize: 20.0
            ),
            data: "<div><span>Q${position+1}. </span><span>["
                + data+"]</span>"+question.description+"</div>",
          ),
          getChoicesWidget(question),
          ButtonBar(
            children: <Widget>[
              RaisedButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(10.0)
                  )
                ),
                child: Text(
                  "Previous",
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: (){
                  pageController.previousPage(
                      duration: Duration(milliseconds: 500),
                      curve: ElasticOutCurve()
                  );
                }
              ),
              RaisedButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                        Radius.circular(10.0)
                    )
                ),
                child: Text(
                  "Next",
                  style: TextStyle(
                    color: Colors.white
                  ),
                ),
                onPressed: (){
                  pageController.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: ElasticOutCurve()
                  );
                },
              ),
              RaisedButton(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(
                        Radius.circular(10.0)
                    )
                ),
                child: Text(
                  "Submit",
                  style: TextStyle(
                    color: Colors.white
                  ),
                ),
                onPressed: (){
                  submitUserResponse();
                },
              )
            ],
          )
        ],
      ),
    );
  }

  getChoicesWidget(Question question){
    switch(question.questionType){
      case "SINGLE_CORRECT":
        return Container(
          child: ListView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int position){
              return RadioListTile(
                title: Title(
                    color: Colors.red,
                    child: Text(question.choices[position])
                ),
                value: question.choices[position],
                groupValue: _selectedValue,
                onChanged: (value){
                  setState(() {
                    _selectedValue = value;
                  });
                  this.currentGuess.clear();
                  this.currentGuess.add(value);
                  _handleUserResponse(question, this.currentGuess);
                }
              );
            },
            itemCount: question.choices.length,
          ),
        );
        break;
      case "MULTIPLE_CORRECT":
        return Container(
          child: ListView.builder(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int position){
              return CheckboxListTile(
                  title: Title(
                      color: Colors.red,
                      child: Text(question.choices[position])
                  ),
                  value: this._isSelected[position],
                  selected: this._isSelected[position],
                  onChanged: (value){
                    setState(() {
                      this._isSelected[position] = value;
                    });
                    this._isSelected[position]?
                      this.currentGuess.add(question.choices[position])
                        : this.currentGuess.remove(question.choices[position]);
                    _handleUserResponse(question, this.currentGuess);
                  }
              );
            },
            itemCount: question.choices.length,
          ),
        );
        break;
      case "TRUE_FALSE":
        return Container(
          child: ListView(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            children: <Widget>[
              RadioListTile(
                  title: Title(
                      color: Colors.red,
                      child: Text("True")
                  ),
                  value: 'true',
                  groupValue: _selectedValue,
                  onChanged: (value){
                    setState(() {
                      _selectedValue = value;
                    });
                    this.currentGuess.clear();
                    this.currentGuess.add(value);
                    _handleUserResponse(question, this.currentGuess);
                  }
              ),
              RadioListTile(
                  title: Title(
                      color: Colors.red,
                      child: Text("False")
                  ),
                  value: 'false',
                  groupValue: _selectedValue,
                  onChanged: (value){
                    setState(() {
                      _selectedValue = value;
                    });
                    this.currentGuess.clear();
                    this.currentGuess.add(value);
                    _handleUserResponse(question, this.currentGuess);
                  }
              ),
            ],
          ),
        );
        break;
      case "YES_NO":
        return Container(
          child: ListView(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            children: <Widget>[
              RadioListTile(
                  title: Title(
                      color: Colors.red,
                      child: Text("Yes")
                  ),
                  value: "Yes",
                  groupValue: _selectedValue,
                  onChanged: (value){
                    setState(() {
                      _selectedValue = value;
                    });
                    this.currentGuess.clear();
                    this.currentGuess.add(value);
                    _handleUserResponse(question, this.currentGuess);
                  }
              ),
              RadioListTile(
                  title: Title(
                      color: Colors.red,
                      child: Text("No")
                  ),
                  value: "No",
                  groupValue: _selectedValue,
                  onChanged: (value){
                    setState(() {
                      _selectedValue = value;
                    });
                    this.currentGuess.clear();
                    this.currentGuess.add(value);
                    _handleUserResponse(question, this.currentGuess);
                  }
              ),
            ],
          ),
        );
        break;
      default:
        return Container(
          child: TextField(
            controller: answerController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.0)
              ),
              hintText: "Enter you answer",
              labelText: "Your Answer"
            ),
            onEditingComplete: (){
              this.currentGuess = [];
              this.currentGuess.add(answerController.text);
              _handleUserResponse(question, this.currentGuess);
            },
          ),
        );//NO_OPTIONS
    }
  }

  _handleUserResponse(Question question, List<String> choice){
    this.currentGuess = choice;
    this.guesses[question.id] = this.currentGuess;
  }

  void submitUserResponse() {
    Future<Map<String, dynamic>> map = QuizService().submitUserResponse(this.guesses);
    map.then((data){
      if(data['statusCode']==200){
        debugPrint(data['body']);
//        final jsonResponse = json.decode(data['body']);

      }
    });
  }

  fetchQuestions(){
    Future<Map<String, dynamic>> map;
    List<Question> newlyFetchedQuestions = new List<Question>();
    map = QuizService().getQuestions(this.questionList.length);
    map.then((data){
      if(data['statusCode']==200){
        setState(() {
          List<dynamic> jsonResponse = json.decode(data['response']);
          for(int i=0;i < jsonResponse.length; i++){
            newlyFetchedQuestions.add(Question(
            jsonResponse[i]['id'],
            jsonResponse[i]['title'],
            jsonResponse[i]['description'],
            jsonResponse[i]['questionType'],
            jsonResponse[i]['choices'],
            jsonResponse[i]['difficultyLevel'],
            jsonResponse[i]['marks']));
          }
          this.questionList.addAll(newlyFetchedQuestions);
        });
      }
    });
  }
}