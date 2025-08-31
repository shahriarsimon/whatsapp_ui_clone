import 'package:flutter/material.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

import '../profile/profilescreen.dart';

class OTPScreen extends StatelessWidget {
  String phonenumber;
  OTPScreen({required this.phonenumber});
  TextEditingController otpcontroller1 = TextEditingController();
  TextEditingController otpcontroller2 = TextEditingController();
  TextEditingController otpcontroller3 = TextEditingController();
  TextEditingController otpcontroller4 = TextEditingController();
  TextEditingController otpcontroller5 = TextEditingController();
  TextEditingController otpcontroller6 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 80),
            uihelper.CustomText(
              text: "Verifying your number",
              height: 20,
              color: Color(0XFF00A884),
              fontWeight: FontWeight.bold,
            ),
            SizedBox(height: 30),
            uihelper.CustomText(
              text: "You’ve tried to register +01${phonenumber}",
              height: 15,
              color: Color(0XFF5E5E5E),
            ),
            uihelper.CustomText(
              text: "recently. Wait before requesting an sms or a call.",
              height: 15,
              color: Color(0XFF5E5E5E),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomText(
                  text: "with your code.",
                  height: 15,
                  color: Color(0XFF5E5E5E),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: uihelper.CustomText(
                    text: "Wrong number?",
                    height: 15,
                    color: Color(0XFF00A884),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomContainer(otpcontroller1),
                SizedBox(width: 10),
                uihelper.CustomContainer(otpcontroller2),
                SizedBox(width: 10),
                uihelper.CustomContainer(otpcontroller3),
                SizedBox(width: 10),
                uihelper.CustomContainer(otpcontroller4),
                SizedBox(width: 10),
                uihelper.CustomContainer(otpcontroller5),
                SizedBox(width: 10),
                uihelper.CustomContainer(otpcontroller6),
              ],
            ),
            SizedBox(height: 30),
            uihelper.CustomText(
              text: "Didn’t receive code?",
              height: 14,
              color: Color(0XFF00A884),
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
      ),
      floatingActionButton: uihelper.CustomButton(
        callback: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> Profilescreen()));
        },
        buttonname: "Next",
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
