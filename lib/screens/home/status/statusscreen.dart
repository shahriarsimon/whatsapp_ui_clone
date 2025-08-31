import 'package:flutter/material.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Statusscreen extends StatelessWidget {
  var statusContent = [
    {
      "image": "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww",
      "name":"Jesica",
      "statustime" : "15 min ago"
    },
    {
      "image": "https://www.shutterstock.com/shutterstock/photos/2151833739/display_1500/stock-photo-portrait-of-a-young-latin-woman-with-pleasant-smile-and-crossed-arms-isolated-on-grey-wall-with-2151833739.jpg",
      "name":"Natasha",
      "statustime" : "5 min ago"
    },
    {
      "image": "https://toppng.com/uploads/preview/stock-person-png-stock-photo-man-11563049686zqeb9zmqjd.png",
      "name":"John",
      "statustime" : "1 day ago"
    },
    {
      "image": "https://plus.unsplash.com/premium_photo-1689530775582-83b8abdb5020?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cmFuZG9tJTIwcGVyc29ufGVufDB8fDB8fHww",
      "name":"Faulkner",
      "statustime" : "1 hour ago"
    },

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              uihelper.CustomText(text: "Status", height: 20),
            ],
          ),
          SizedBox(height: 10),
          ListTile(
            leading: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Stack(
                children: [
                  CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(
                    "https://37assets.37signals.com/svn/765-default-avatar.png",
                  ),
                ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Color(0XFF00A884) ,
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: Color(0XFFFFFFFF),
                          size: 15,
                        ),
                      ) ,
                    ),
                  )
              ]
              ),

            ),
            title: uihelper.CustomText(text: "My Status", height: 20) ,
            subtitle:uihelper.CustomText(text: "Tap to add status update", height: 15) ,
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween ,
              children: [
                uihelper.CustomText(text: "Recent updates", height: 15),
            Icon(Icons.arrow_drop_down,color: Color(0XFF5E5E5E) ,),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: ListView.builder(itemBuilder: (context, index) {
              return ListTile(
                leading:CircleAvatar(
                 backgroundImage:NetworkImage(statusContent[index]["image"].toString()) ,
                ),
                title: uihelper.CustomText(text: statusContent[index]["name"].toString(), height: 16,fontWeight: FontWeight.bold,),
                subtitle: uihelper.CustomText(text: statusContent[index]["statustime"].toString(), height: 14,),
              );
            
            },
            itemCount: statusContent.length ,
            ),
          )


        ],
      ),
    );
  }
}
