import 'package:flutter/material.dart';
import 'package:whatsapp_series/screens/login/loginScreen.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Onboadingscreen extends StatelessWidget {
  const Onboadingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 100,
              backgroundImage: AssetImage("assets/images/scan.png"),
            ),
            SizedBox(height: 20),
            uihelper.CustomText(
              text: "Welcome to WhatsApp",
              height: 20,
              color: Color(0XFF000000),
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomText(text: "Read out", height: 14),
                uihelper.CustomText(
                  text: " Privacy Policy. ",
                  height: 14,
                  color: Color(0XFF0C42CC),
                ),
                uihelper.CustomText(
                  text: "Tap \"Agree and continue\"",
                  height: 14,
                  color: Color(0XFF5E5E5E),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomText(
                  text: "to accept the",
                  height: 14,
                  color: Color(0XFF5E5E5E),
                ),
                uihelper.CustomText(
                  text: " Terms of Service ",
                  height: 14,
                  color: Color(0XFF0C42CC),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: uihelper.CustomButton(
        callback: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> Loginscreen() ));
        },
        buttonname: "Agree and continue",

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat ,
    );
  }
}
