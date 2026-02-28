import 'package:chat/pages/loginpage.dart';
import 'package:chat/pages/mainpage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';




class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "mainpage": (context) => Mainpage()
      },
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      home: const Loginpage()
    );
  }
}

