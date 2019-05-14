import 'package:flutter/material.dart';
import 'package:world_cup_trivia/services/user_service.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:world_cup_trivia/utils/my_app_theme.dart';
import 'otp_verification.dart';

class MobileVerification extends StatefulWidget{
  final String mobile;

  MobileVerification(this.mobile);

  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _MobileVerificationState(this.mobile);
  }

}

class _MobileVerificationState extends State<MobileVerification> {
  TextEditingController mobileController = TextEditingController();

  String _mobile;

  _MobileVerificationState(this._mobile);

  @override
  void initState() {
    super.initState();
    mobileController.text = this._mobile;
  }

  @override
  Widget build(BuildContext context) {

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Title(
          color: Colors.primaries[0],
          child: Text("Verify Mobile Number")
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 70.0, bottom: 120.0),
                child: Icon(
                  MdiIcons.emailOpen,
                  size: 75.0,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  TextFormField(
                    controller: mobileController,
                    decoration: InputDecoration(
                        labelText: "Mobile Number",
                        hintText: "We will send you one time sms"),
                    validator: (String value) {
                      if (value.isEmpty) {
                        return "Please enter valid mobile number";
                      }
                    },
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    child: Text("We will send you one time sms"),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 20.0, bottom: 20.0),
                    child: Container(
                      decoration: MyAppTheme().getGradientDecoration(),
                      width: double.infinity,
                      height: 50.0,
                      child: RaisedButton(
                          child: Text("CONTINUE"),
                          onPressed: (){
                            if (mobileController.text.length>0) {
                              onContinueClick();
                            }
                          }
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  onContinueClick() {
    debugPrint("Send sms to ${mobileController.text}");
    Navigator.of(context).push(
        MaterialPageRoute(
            builder: (BuildContext context)=>OtpVerification(this.mobileController.text)
        )
    );
    /*Future<Map<String, dynamic>> map;

    map = UserService().generateSMSForCodeVerification(mobileController.text);

    map.then((data) {
      debugPrint("Status Code: "+data['statusCode'].toString());
      if (data['statusCode'] == 201) {
        //Failed to send sms
      } else if(data['statusCode'] == 202){
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (BuildContext context)=>OtpVerification(this.mobileController.text)
          )
        );
      }
    });*/
  }
}