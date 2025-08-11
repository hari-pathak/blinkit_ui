
import 'dart:async';

import 'package:blinkit_ui/domain/constants/appcolors.dart';
import 'package:blinkit_ui/repository/screens/login/loginscreen.dart';
import 'package:blinkit_ui/repository/widgets/uihelper.dart';
import 'package:flutter/material.dart';


class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override

  void initState(){
    super.initState();
    Timer(Duration(seconds: 3), (){
      Navigator.pushReplacement(context, MaterialPageRoute(
          builder: (context) => LoginScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     backgroundColor: AppColors.scaffoldbackground,
     body: Column(
       mainAxisAlignment: MainAxisAlignment.center,
       children: [
         UiHelper.customImage(img: "image11.png")

       ],
     ),
   );
  }
}