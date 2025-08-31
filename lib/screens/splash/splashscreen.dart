import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsapp_series/screens/onboading/boarding.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), (){
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Onboadingscreen()));
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              "assets/images/wp logo.png",
              width: 120,
              height: 120,
              fit: BoxFit.contain, // ensures it doesn't stretch
            ),
            SizedBox(height: 20,),
            uihelper.CustomText(text: "WhatsApp", height: 18,fontWeight: FontWeight.bold
            )

          ],
        ),
      ),
    );

  }
}
