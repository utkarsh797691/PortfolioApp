import 'package:flutter/material.dart';
import 'package:portfolio2/about.dart';
import 'package:portfolio2/projects.dart';
import 'home.dart';
void main() {
  runApp(MaterialApp(
    initialRoute: 'home',
    debugShowCheckedModeBanner: false,
    routes: {
      'home' : (context) => MyHome(),
      'about': (context) => MyAbout(),
      'projects': (context) => MyProject()
    },
  ));
}