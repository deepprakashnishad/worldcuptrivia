import 'dart:async';

import 'package:flutter/material.dart';
import 'package:world_cup_trivia/app_screens/pin_entry_text_field.dart';
import 'package:flutter/services.dart';
import 'package:world_cup_trivia/utils/my_app_theme.dart';

class OtpVerification extends StatefulWidget{

  String mobile;

  OtpVerification(this.mobile);
  
  @override
  State<StatefulWidget> createState() {
    return _OtpVerificationState(this.mobile);
  }

}

class _OtpVerificationState extends State<OtpVerification> {
  
  String mobile;

  static const platform = const MethodChannel('flutter.native/helper');

  static final int DURATION = 240;

  Timer _timer;

  int _timeLeft = DURATION;
  int _min, _sec;

  bool isResendCodeVisible = false;

  String _otp = '';
  
  _OtpVerificationState(this.mobile);

  Future<void> responseFromNativeCode() async {
    String response = "";
    try {
      final String result = await platform.invokeMethod('getOTPFromSMS');
      response = result;
      setState(() {
        _otp = response;
      });
    } on PlatformException catch (e) {
      response = "Failed to Invoke: '${e.message}'.";
    }
  }

  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    responseFromNativeCode();
    _min = (DURATION/60).floor();
    _sec = DURATION%60;

    _startTimer();
  }

  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("OTP Verification")
      ),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Text(
              "Verification Code",
              textScaleFactor: 1.5,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                "Please type the verification code sent to ${this.mobile}",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
                textAlign: TextAlign.center,
              ),
            ),
            PinEntryTextField(
              fields: 4,
              fillColor: Colors.teal,
              textColor: Colors.white,
              pin: _otp,
              onSubmit: (String pin){
                /*showDialog(
                    context: context,
                    builder: (context){
                      return AlertDialog(
                        title: Text("Pin"),
                        content: Text('Pin entered is $pin'),
                      );
                    }
                );*/ //end showDialog()
                verifyOtpOnServer(pin);
              }, // end onSubmit
              showFieldAsBox: true,
            ),
            Text(
              "${_min}:${_sec} sec",
              style: TextStyle(
                color: Colors.black87,
                fontWeight:FontWeight.w800,
                letterSpacing: 1.2
              ),
              textScaleFactor: 1.2,
            ),
            Visibility(
              visible: isResendCodeVisible,
              child: FlatButton(
                onPressed: (){
                  isResendCodeVisible = false;
                  _timeLeft = DURATION;
                  _startTimer();
                },
                child: Row(
                  children: <Widget>[
                    Text(
                      "Didn't recieve the OTP? ",
                      style: TextStyle(
                        color: Colors.black87
                      ),
                    ),
                    Text(
                      "Resend Code",
                      style: TextStyle(
                      ),
                    )
                  ],
                )
              ),
            ),
            Padding(
                padding: EdgeInsets.all(20.0),
                child: Container(
                  decoration: MyAppTheme().getGradientDecoration(),
                  width: double.infinity,
                  height: 50.0,
                  child: RaisedButton(
                    child: Text("Verify"),
                    onPressed: () {
                      verifyOtpOnServer(_otp);
                    },
                  ),
                )
            ),
          ],
        ),
      ),
    );
  }

  void verifyOtpOnServer(String pin){
    //Todo  - Send otp pin to server for verification
    debugPrint(pin);
  }

  void _startTimer(){
    const oneSec = const Duration(seconds: 3);
    _timer = new Timer.periodic(
      oneSec, (Timer timer) => setState(() {
          if (_timeLeft < 1) {
            isResendCodeVisible = true;
            timer.cancel();
          } else {
            _timeLeft = _timeLeft - 1;
            _min = (_timeLeft/60).floor();
            _sec = (_timeLeft%60);
          }
        }
      )
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

}