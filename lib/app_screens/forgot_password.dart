import 'package:flutter/material.dart';
import 'package:world_cup_trivia/services/user_service.dart';
import 'package:world_cup_trivia/utils/dialogUtils.dart';
import 'package:world_cup_trivia/utils/my_app_theme.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class ForgotPassword extends StatefulWidget{
  String _email;

  ForgotPassword(this._email);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return ForgotPasswordState(this._email);
  }

}

class ForgotPasswordState extends State<ForgotPassword> {

  String _email;

  ForgotPasswordState(this._email);

  TextEditingController emailController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController.text = this._email;
  }

  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Title(
          color: Colors.primaries[0],
          child: Text("Forgot Password")
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal:20.0,vertical:0.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 70.0, bottom: 140.0),
                child: Icon(
                  MdiIcons.emailOpen,
                  size: 75.0,
                ),
              ),
              Column(
                children: <Widget>[
                  TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                          labelText: "Email Id",
                          hintText: "Enter registered email eg. test@abc.com"),
                      validator: (String value) {
                        if (value.isEmpty) {
                          return "Please enter registered email";
                        }
                      },
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 0.0),
                    child: Text(
                      "We will send you one time email message",
                      style: TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 0.0),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Container(
                            decoration: MyAppTheme().getGradientDecoration(),
                            width: 150.0,
                            height: 50.0,
                            child: RaisedButton(
                                child: Text("CONTINUE"),
                                onPressed: ()=>(){
                                  if (emailController.text.length>0) {
                                    onContinueClick();
                                  }
                                }
                            ),
                          )
                        )
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  onContinueClick() {
    debugPrint("Send email to ${emailController.text}");
    Future<Map<String, dynamic>> map;

    map = UserService().requestPasswordResetEmail(emailController.text);

    map.then((data) {
      debugPrint("Status Code: "+data['statusCode'].toString());
      if (data['statusCode'] == 201) {
        DialogUtils().showSnackBar("Password reset failed. Please try again later.", context);
      } else if(data['statusCode'] == 202){
        DialogUtils().showSnackBar("Email sent to email.", context);
      }else if(data['statusCode'] == 203){
        DialogUtils().showSnackBar("Email id is not registered", context);
      }
    });
  }
}