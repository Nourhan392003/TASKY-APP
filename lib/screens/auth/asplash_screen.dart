import 'package:flutter/material.dart';
import 'dart:async';

import 'package:tasky_app/screens/auth/login_screen.dart';



void main() {
  runApp(TaskyApp());
}

class TaskyApp extends StatelessWidget {
  const TaskyApp({super.key});
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
   static String routeName = 'SplashScreen';

  const SplashScreen({super.key});
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5F33E1), // Background color
      body: Center(
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Task',
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontSize: 34,
                
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: 'y',
                style: TextStyle(
                     
                  color: Color(0xffF5F876),
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ]
           
          ),
        ),
      ),
    );
  }
}
