import 'package:flutter/material.dart';
import 'package:whatsapp_series/screens/home/calls/callssreen.dart';
import 'package:whatsapp_series/screens/home/camera/camerascreen.dart';
import 'package:whatsapp_series/screens/home/chats/chatsscreen.dart';
import 'package:whatsapp_series/screens/home/status/statusscreen.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Homescreens extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4 ,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          bottom: TabBar(tabs: [
            Tab(icon: Icon(Icons.camera_alt) ,),
            Tab(text: "CHATS" , ),
            Tab(text:  " STATUS ",),
            Tab(text: " CALLS ",),
          ],indicatorColor:  Colors.white,) ,
          toolbarHeight: 125,
          title: uihelper.CustomText(
            text: "WhatsApp",
            height: 20,
            color: Colors.white,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: IconButton(onPressed: (){}, icon: Image.asset("assets/images/Search.png") ),
            )  ,
            IconButton(onPressed: (){}, icon: Icon(Icons.more_vert_sharp))
          ],
        ),
        body: TabBarView(children: [
        Camerascreen(),
          Chatsscreen(),
          Statusscreen(),
          Callssreen(),
        ]) ,
      ),
    );
  }
}
