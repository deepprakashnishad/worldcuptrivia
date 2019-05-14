import 'package:flutter/material.dart';

class PinEntryTextField extends StatefulWidget{
  int fields;
  var onSubmit;
  double fieldWidth;
  double fontSize;
  bool isTextObscure;
  bool showFieldAsBox;
  Color textColor;
  Color fillColor;
  Color bgColor;
  Color borderColor;
  String pin;

  final Function() notifyPinChange;


  PinEntryTextField({this.fields : 4, this.onSubmit, this.fieldWidth : 40.0,
    this.fontSize : 20.0, this.isTextObscure: false, this.showFieldAsBox : false,
    this.fillColor: Colors.black, this.bgColor: Colors.white, this.borderColor: Colors.black,
    this.textColor: Colors.black, this.pin:"", @required this.notifyPinChange}
  ) : assert(fields > 0);


  @override
  State createState() {
    return PinEntryTextFieldState();
  }
}

class PinEntryTextFieldState extends State<PinEntryTextField>{

  List<String> _pin;
  List<FocusNode> _focusNodes;
  List<TextEditingController> _textControllers;

  @override
  void initState() {
    _pin = List<String>(widget.fields);

    _focusNodes =  List<FocusNode>(widget.fields);
    for(int i=0;i<widget.fields;i++){
      _focusNodes[i]=FocusNode();
    }

    _textControllers = List<TextEditingController>(widget.fields);
    super.initState();
  }

  @override
  void dispose() {
    _focusNodes.forEach( (FocusNode f) => f.dispose());
    _textControllers.forEach((TextEditingController t) => t.dispose());
  }

  void clearTextFields(){
    _textControllers.forEach((TextEditingController tEditController) => tEditController.clear());
  }

  Widget buildTextField(int i, BuildContext context){

    _textControllers[i] = TextEditingController();
    _textControllers[i].text = _pin[i];

    _focusNodes[i].addListener((){
      if(_focusNodes[i].hasFocus) {
        _textControllers[i].clear();
      }
    });
    return Container(
      width: widget.fieldWidth,
      margin: EdgeInsets.only(right: 10.0),
      child: TextField(
        controller: _textControllers[i],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: widget.textColor,
            fontSize: widget.fontSize
        ),
        focusNode: _focusNodes[i],
        autofocus: true,
        obscureText: widget.isTextObscure,
        decoration: InputDecoration(
          fillColor: widget.fillColor,
          filled: true,
          counterText: "",
          border: widget.showFieldAsBox ? OutlineInputBorder(borderSide: BorderSide(width: 2.0)) : null
        ),
        onChanged: (String str){
          _pin[i] = str;
          _focusNodes[i].unfocus();
          if(i+1 != widget.fields){
            FocusScope.of(context).requestFocus(_focusNodes[i+1]);
          }else{
            clearTextFields();
            FocusScope.of(context).requestFocus(_focusNodes[0]);
            widget.onSubmit(_pin.join());
          }
        },
        onSubmitted: (String str){
          clearTextFields();
          widget.onSubmit(_pin.join());
        },
      ),
    );
  }

  Widget generateTextFields(BuildContext context){

    List<Widget> textFields = List.generate(widget.fields, (int i){
      return buildTextField(i, context);
    });

    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        verticalDirection: VerticalDirection.down,
        children: textFields
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isAllPinSet = true;
    List<String> strArr = widget.pin.split("");
    for(int i=0;i<strArr.length;i++){
      setState(() {
        _pin[i] = strArr[i];
      });
    }

    return Container(
      child: generateTextFields(context),
    );
  }


}
