import 'package:flutter/material.dart';

class DialogUtils{
  static final DialogUtils _singleton = new DialogUtils._internal();

  factory DialogUtils() {
    return _singleton;
  }

  DialogUtils._internal();

  showSnackBar(String content, BuildContext context){
    SnackBar snackBar = SnackBar(
        content: Text(content)
    );
    Scaffold.of(context).showSnackBar(snackBar);
  }
}