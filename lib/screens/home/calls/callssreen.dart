import 'package:flutter/material.dart';
import 'package:whatsapp_series/widgets/uihelper.dart';

class Callssreen extends StatelessWidget {
  var callContent = [
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Barlox",
      "calltime": "11 min ago",
    },
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3Q8o4ZZczMNwDB70TqCB08qbJlHBr8dwamg&s",
      "name": "Cherry",
      "calltime": "17 min ago",
    },
    {
      "images":
          "https://images.unsplash.com/photo-1568602471122-7832951cc4c5?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTh8fHBlcnNvbnxlbnwwfHwwfHx8MA%3D%3D",
      "name": "Jonson",
      "calltime": "10 min ago",
    },
    {
      "images":
          "https://plus.unsplash.com/premium_photo-1682096358356-5ffbe52b7aa1?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8aGFwcHklMjBtYW58ZW58MHx8MHx8fDA%3D",
      "name": "Charls",
      "calltime": "11 min ago",
    },
    {
      "images":
          "https://plus.unsplash.com/premium_photo-1682090160063-dbe8ae649fc6?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      "name": "Rubin",
      "calltime": "6 min ago",
    },
    {
      "images":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBvqzyx_zoi6q2c0Gd1XnE7wysD9PGOLe3-A&s",
      "name": "Oxford",
      "calltime": "4 min ago",
    },
    {
      "images":
          "https://media.istockphoto.com/id/1399565382/photo/young-happy-mixed-race-businessman-standing-with-his-arms-crossed-working-alone-in-an-office.jpg?s=612x612&w=0&k=20&c=buXwOYjA_tjt2O3-kcSKqkTp2lxKWJJ_Ttx2PhYe3VM=",
      "name": "Virat",
      "calltime": "2 min ago",
    },
    {
      "images":
          "https://img.freepik.com/premium-photo/smiling-young-man-holding-smart-phone-looking-it-portrait-happy-man-using-mobile-phone-isolated-green-background_255757-1880.jpg",
      "name": "Shahriar",
      "calltime": "1 min ago",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 20),
              uihelper.CustomText(text: "Recent", height: 18),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: NetworkImage(
                      callContent[index]["images"].toString(),
                    ),
                  ),
                  title: uihelper.CustomText(
                    text: callContent[index]["name"].toString(),
                    height: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                  subtitle: uihelper.CustomText(
                    text: callContent[index]["calltime"].toString(),
                    height: 16,
                  ),
                  trailing: IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.call),
                    color: Color(0XFF00A884),
                  ),

                );
              },
              itemCount: callContent.length,
            ),
          ),
        ],
      ),
    );
  }
}
