import 'package:flutter/material.dart';

class MyAppTheme{
  getGradientDecoration(){
    return BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment(-1.0,-1.0),
        end: Alignment(1.0,1.0),
        colors: [
          Colors.teal,
          Colors.tealAccent
        ],
        stops: [0.3,1.0]
      ),
      borderRadius: new BorderRadius.all(Radius.circular(10.0))
    );
  }
}