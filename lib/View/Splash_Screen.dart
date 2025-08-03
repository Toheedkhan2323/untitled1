import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled1/Home_Screen.dart';
import 'package:untitled1/View/Login_Screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   setState(() {
isLogin();
   });

  }
  void isLogin()async{
    SharedPreferences sp =await SharedPreferences.getInstance();
    bool isLogin=sp.getBool('isLogin')??false;
    if(isLogin){
      Timer(Duration(seconds: 3),(){
        Navigator.push(context,MaterialPageRoute(builder: (context)=>HomeScreen()));
      });
    }
    else{
      Timer(Duration(seconds: 3),(){
        Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image(image: AssetImage("assets/pexels-cottonbro-7181810.jpg"),fit: BoxFit.cover,),
    );
  }
}
