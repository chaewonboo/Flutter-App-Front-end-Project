import 'package:flutter/material.dart';
import 'home.dart';


void main() {
  runApp(
    MaterialApp(
      theme: ThemeData.light(),
      initialRoute: '/', 
      routes: {
        '/': (BuildContext context) => Home(),
      }
    ),
  );
}
