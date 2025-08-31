import 'package:flutter/material.dart';

import '../contact/contactscreen.dart';

class Chatsscreen extends StatelessWidget {
  // Updated chat data based on your screenshot
  var arrContent = [
    {
      "images":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Barlox",
      "lastmessage": "shit",
      "time": "06:45 am",
      "msg": "17"
    },
    {
      "images":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Cherry",
      "lastmessage": "oh",
      "time": "09:06 am",
      "msg": "1"
    },
    {
      "images":
      "https://images.unsplash.com/photo-1568602471122-7832951cc4c5?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fHBlcnNvbnxlbnwwfHwwfHx8MA%3D%3D",
      "name": "Jonson",
      "lastmessage": "WTC Now",
      "time": "05:45 am",
      "msg": "7"
    },
    {
      "images":
      "https://plus.unsplash.com/premium_photo-1682096358356-5ffbe52b7aa1?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aGFwcHklMjBtYW58ZW58MHx8MHx8fDA%3D",
      "name": "Charls",
      "lastmessage": "last message from me",
      "time": "06:45 am",
      "msg": "17"
    },
    {
      "images":
      "https://plus.unsplash.com/premium_photo-1682090160063-dbe8ae649fc6?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "name": "Rubin",
      "lastmessage": "shit",
      "time": "09:06 am",
      "msg": "1"
    },
    {
      "images":
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBvqzyx_zoi6q2c0Gd1XnE7wysD9PGOLe3-A&s",
      "name": "Oxford",
      "lastmessage": "shit",
      "time": "05:45 am",
      "msg": "7"
    },
    {
      "images":
      "https://media.istockphoto.com/id/1399565382/photo/young-happy-mixed-race-businessman-standing-with-his-arms-crossed-working-alone-in-an-office.jpg?s=612x612&w=0&k=20&c=buXwOYjA_tjt2O3-kcSKqkTp2lxKWJJ_Ttx2PhYe3VM=",
      "name": "Virat",
      "lastmessage": "shit",
      "time": "06:45 am",
      "msg": "17"
    },
    {
      "images":
      "https://img.freepik.com/premium-photo/smiling-young-man-holding-smart-phone-looking-it-portrait-happy-man-using-mobile-phone-isolated-green-background_255757-1880.jpg",
      "name": "Shahriar",
      "lastmessage": "shit",
      "time": "09:06 am",
      "msg": "1"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: arrContent.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage:
              NetworkImage(arrContent[index]["images"].toString()),
            ),
            title: Text(
              arrContent[index]["name"].toString(),
              style:   TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(arrContent[index]["lastmessage"].toString()),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  arrContent[index]["time"].toString(),
                  style:  TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                 SizedBox(height: 5),
                CircleAvatar(
                  radius: 12,
                  backgroundColor: Colors.green,
                  child: Text(
                    arrContent[index]["msg"].toString(),
                    style:  TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Contactscreen()),
          );
        },
        child: CircleAvatar(
          radius: 35,
          backgroundColor:  Color(0XFF008665),
          child: ClipOval(
            child: Image.asset(
              "assets/images/mode.png",
              width: 35,
              height: 35,
            ),
          ),
        ),
      ),
    );
  }
}
