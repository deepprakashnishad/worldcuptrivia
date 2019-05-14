import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:world_cup_trivia/app_screens/forgot_password.dart';
import 'package:world_cup_trivia/services/user_service.dart';
import 'package:flutter_facebook_login/flutter_facebook_login.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:world_cup_trivia/utils/dialogUtils.dart';
import 'package:world_cup_trivia/utils/my_app_theme.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'mobile_verification.dart';

class Login extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _LoginState();
  }
}

class _LoginState extends State<Login> {
  var _loginFormKey = GlobalKey<FormState>();

  String username, password;
  bool isPasswordVisible = true;
  bool isNewUser = false;
  int state=0;

  TextEditingController addressController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool isLoggedIn = false, rememberMe = false;

  GoogleSignInAccount _currentUser;
//  String _contactText;



  GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: <String>[
      'email',
      'https://www.googleapis.com/auth/contacts.readonly',
    ],
  );

  void onLoginStatusChanged(bool isLoggedIn) {
    setState(() {
      this.isLoggedIn = isLoggedIn;
    });
  }


  @override
  Widget build(BuildContext context) {
    TextStyle textStyle = Theme.of(context).textTheme.title;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            isNewUser? "REGISTER":"LOGIN"
          ),
        ),
        body: Form(
            key: _loginFormKey,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal:20.0, vertical: 0.0),
              child: ListView(
            children: <Widget>[
            Visibility(
                  visible: isNewUser,
                  child: TextFormField(
                    controller: nameController,
                    decoration: InputDecoration(
                        labelText: "Name",
                        hintText: "Enter full name"),
                    validator: (String value) {
                      if (value.isEmpty) {
                        return "Please enter fullname";
                      }
                    },
                  )),
            Visibility(
              visible: isNewUser,
              child: TextFormField(
                controller: mobileController,
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  hintText: "10 digit mobile number",
                ),
                keyboardType: TextInputType.phone,
                validator: (String value) {
                  if (value.isEmpty) {
                    return "Please enter mobile number";
                  }
                },
              ),
            ),
            Visibility(
              child: TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter valid email eg. test@abc.com"),
                validator: (String value) {
                  if (value.isEmpty) {
                    return "Please enter email";
                  }
                },
              ),
            ),
            Visibility(
              visible: isNewUser,
              child: TextFormField(
                controller: addressController,
                decoration: InputDecoration(
                    labelText: "Address",
                    hintText: "Enter address"),
                validator: (String value) {
                  if (value.isEmpty) {
                    return "Please enter address";
                  }
                },
              ),
            ),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                  labelText: "Password",
                  hintText: "Minimum 6 characters",
                  suffixIcon: IconButton(
                    icon: isPasswordVisible
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                  )),
              obscureText: !isPasswordVisible,
            ),
            Visibility(
              visible: isNewUser,
              child: TextFormField(
                controller: confirmPasswordController,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  hintText: "Enter same password",
                ),
                validator: (value) {
                  if (value != passwordController.text && isNewUser) {
                    return "Please re-enter same password";
                  }
                },
                obscureText: true,
              )
            ),
            Visibility(
              visible: !isNewUser,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Flexible(
                      fit: FlexFit.loose,
                      child: CheckboxListTile(
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Title(
                            color: Colors.amber,
                            child: Text(
                              "Remember Me",
                              style: TextStyle(
                                fontWeight: FontWeight.bold
                              ),
                            )
                        ),
                        value: rememberMe,
                        onChanged: (value){
                          setState(() {
                            rememberMe = value;
                          });
                        }
                      ),
                    ),
                    Flexible(
                      child: FlatButton(
                        child: Text(
                          "Forgot Password",
                          style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.w900
                          ),
                        ),
                        onPressed: (){
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (BuildContext context) => ForgotPassword(emailController.text))
                          );
                        }
                      ),
                    )
                  ],
                ),
            ),

            Padding(
                padding: EdgeInsets.all(20.0),
                child: Container(
                  decoration: MyAppTheme().getGradientDecoration(),
                  width: 150.0,
                  height: 50.0,
                  child: RaisedButton(
                    child: getButtonChildWidget(),
                    onPressed: () {
                      if (_loginFormKey.currentState.validate()) {
                        onClickLogin();
                        refreshScreenOnStateChange(1);
                      }
                    },
                  ),
                )
            ),
            Visibility(
              visible: !isNewUser,
              child: Row(
                children: <Widget>[
                  Expanded(child: Divider()),
                  Text("OR"),
                  Expanded(child: Divider())
                ],
              ),
            ),
            Visibility(
              visible: !isNewUser,
              child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Container(
                    width: 150.0,
                    height: 50.0,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.indigo,
                          Colors.indigoAccent
                        ],
                        stops: [0.3,1.0]
                      ),
                      borderRadius: new BorderRadius.all(Radius.circular(10.0))
                    ),
                    child: RaisedButton.icon(
                      onPressed: () => initiateFacebookLogin(),
                      icon: Icon(
                        MdiIcons.facebookBox
                      ),
                      label: Text(
                        "Facebook",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.0
                        ),
                      ),
                    ),
                  )
              ),
            ),
            Visibility(
              visible: !isNewUser,
              child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Container(
                    width: 150.0,
                    height: 50.0,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Colors.red,
                              Colors.redAccent
                            ],
                            stops: [0.3,1.0],
                        ),
                        borderRadius: new BorderRadius.all(Radius.circular(10.0))
                    ),
                    child: RaisedButton.icon(
                      icon: Icon(
                        MdiIcons.google,
                        size: 32.0,
                      ),
                      label: Text(
                        "Google",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20.0
                        ),
                      ),
                      onPressed: () => initiateGoogleSignIn(),
                    ),
                  )
              ),
            ),
            Padding(
              padding: EdgeInsets.all(20.0),
                child: Container(
                  width: 150.0,
                  height: 50.0,
                  child: FlatButton(
                    color: Colors.transparent,
                    child: Text(
                      isNewUser
                          ? "Already have account? Sign In"
                          : "Don't have an account? Sign Up",
                      textScaleFactor: 1.2,
                      style: TextStyle(
                        color: Theme.of(context).primaryColor
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        isNewUser = !isNewUser;
                      });
                    },
                  ),
                )
              ),
            ],
          ),
        ),
      )
    );
  }

  Future<void> initiateGoogleSignIn() async{
    try {
      await _googleSignIn.signIn();
    } catch (error) {
      print(error);
    }
  }

  /*@override
  void initState() {
    super.initState();
    _googleSignIn.onCurrentUserChanged.listen((GoogleSignInAccount account) {
      setState(() {
        _currentUser = account;
      });
      if (_currentUser != null) {
        UserService().loginWithSocialAccount(_currentUser.email);
      }
    });
    _googleSignIn.signInSilently();
  }*/

  onClickLogin() {
    Future<Map<String, dynamic>> map;
    if (!isNewUser) {
      map = UserService().login(emailController.text, passwordController.text);
      map.then((data) {
        if(data['statusCode'] == 201 || data['statusCode'] == 203){
          DialogUtils().showSnackBar(data['response']["Error"][0]["EM"], context);
          refreshScreenOnStateChange(0);
        }
        else if (data['statusCode'] == 202) {
          refreshScreenOnStateChange(2);
          UserService().saveLoginDetails(data['response']);
        }
      });
    } else {
      Navigator.of(context).push(
          MaterialPageRoute(builder:
              (BuildContext context)=>MobileVerification(this.mobileController.text)
          )
      );
      //Todo Uncomment below code once connected to real time api
      /*
      map = UserService().register(
        addressController.text,
        passwordController.text,
        nameController.text,
        mobileController.text,
        emailController.text
      );
      refreshScreenOnStateChange(2);
      map.then((data) {
        if (data['statusCode'] == 202) {
          refreshScreenOnStateChange(2);
          Navigator.of(context).push(
              MaterialPageRoute(builder:
                  (BuildContext context)=>MobileVerification(this.mobileController.text)
              )
          );
          UserService().saveLoginDetails(data['response']);
        } else if(data['statusCode'] == 201){
          DialogUtils().showSnackBar("User already exists", context);
          refreshScreenOnStateChange(0);
        }
      });*/
    }
  }

  void initiateFacebookLogin() async {
    var facebookLogin = FacebookLogin();
    var facebookLoginResult =
    await facebookLogin.logInWithReadPermissions(['email']);
    switch (facebookLoginResult.status) {
      case FacebookLoginStatus.error:
        print("Error");
        onLoginStatusChanged(false);
        break;
      case FacebookLoginStatus.cancelledByUser:
        print("CancelledByUser");
        onLoginStatusChanged(false);
        break;
      case FacebookLoginStatus.loggedIn:
        print("LoggedIn");

        final facebookProfile = UserService().getFacebookProfile(facebookLoginResult.accessToken.token);
        debugPrint(facebookProfile);

        final profile = json.decode(facebookProfile.body);
        UserService().loginWithSocialAccount(profile['email']);
        onLoginStatusChanged(true);
        break;
    }
  }

  Widget getButtonChildWidget(){
    if(state==0){
      return Text(
        isNewUser? "Sign Up":"Sign In",
        textScaleFactor: 1.5,
        style: TextStyle(
          color: Colors.white
        ),
      );
    }else if(state==1){
      return SizedBox(
        width: 30,
        height: 30,
        child: CircularProgressIndicator(
          value: null,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
        ),
      );
    }else{
      return Icon(Icons.check, color: Colors.white);
    }
  }

  refreshScreenOnStateChange(state){
    setState(() {
      this.state = state;
    });
  }
}
