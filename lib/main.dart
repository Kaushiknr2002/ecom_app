import 'package:ecom_app/main.dart';
import 'package:flutter/material.dart';
import 'package:ecom_app/views/signup/signup_page.dart';

void main(){
  runApp(MaterialApp(home: MyApp(),
  debugShowCheckedModeBanner: false,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SignupPage();
  }
}