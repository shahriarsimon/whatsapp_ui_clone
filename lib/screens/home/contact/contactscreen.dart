import 'package:flutter/material.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Contactscreen extends StatelessWidget {
  var contactContent = [
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Barlox",
      "status": "busy",
    },
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Cherry",
      "status": "cool",
    },
    {
      "images":
          "https://images.unsplash.com/photo-1568602471122-7832951cc4c5?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fHBlcnNvbnxlbnwwfHwwfHx8MA%3D%3D",
      "name": "Jonson",
      "status": "peacefull",
    },
    {
      "images":
          "https://plus.unsplash.com/premium_photo-1682096358356-5ffbe52b7aa1?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aGFwcHklMjBtYW58ZW58MHx8MHx8fDA%3D",
      "name": "Charls",
      "status": "busy",
    },
    {
      "images":
          "https://plus.unsplash.com/premium_photo-1682090160063-dbe8ae649fc6?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "name": "Rubin",
      "status": "busy",
    },
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBvqzyx_zoi6q2c0Gd1XnE7wysD9PGOLe3-A&s",
      "name": "Oxford",
      "status": "busy",
    },
    {
      "images":
          "https://media.istockphoto.com/id/1399565382/photo/young-happy-mixed-race-businessman-standing-with-his-arms-crossed-working-alone-in-an-office.jpg?s=612x612&w=0&k=20&c=buXwOYjA_tjt2O3-kcSKqkTp2lxKWJJ_Ttx2PhYe3VM=",
      "name": "Virat",
      "status": "busy",
    },
    {
      "images":
          "https://img.freepik.com/premium-photo/smiling-young-man-holding-smart-phone-looking-it-portrait-happy-man-using-mobile-phone-isolated-green-background_255757-1880.jpg",
      "name": "Shahriar",
      "status": "destroyed",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww",
      "name": "Jesica",
      "status": "busy",
    },
    {
      "image":
          "https://www.shutterstock.com/shutterstock/photos/2151833739/display_1500/stock-photo-portrait-of-a-young-latin-woman-with-pleasant-smile-and-crossed-arms-isolated-on-grey-wall-with-2151833739.jpg",
      "name": "Natasha",
      "status": "haha",
    },
    {
      "image":
          "https://toppng.com/uploads/preview/stock-person-png-stock-photo-man-11563049686zqeb9zmqjd.png",
      "name": "John",
      "status": "busy",
    },
    {
      "image":
          "https://plus.unsplash.com/premium_photo-1689530775582-83b8abdb5020?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cmFuZG9tJTIwcGVyc29ufGVufDB8fDB8fHww",
      "name": "Faulkner",
      "status": "busy",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: uihelper.CustomText(
          text: "Select Contact",
          height: 16,
          color: Colors.white,
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_rounded)),
        ],
      ),
      body: ListView.builder(
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: NetworkImage(
                contactContent[index]["img"].toString(),
              ),
            ),
            title: uihelper.CustomText(
              text: contactContent[index]["name"].toString(),
              height: 16,
              fontWeight: FontWeight.bold,
              color: Color(0XFF000000),
            ),
            subtitle: uihelper.CustomText(
              text: contactContent[index]["status"].toString(),
              height: 14,
              color: Colors.grey,
            ),
          );
        },
        itemCount: contactContent.length,
      ),
    );
  }
}
