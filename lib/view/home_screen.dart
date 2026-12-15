import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List fruits = [
    "apple",
    "banana",
    "mango",
    "grapes",
    "orange",
    "apple",
    "banana",
    "mango",
    "grapes",
    "orange",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          SizedBox(
            height: 100,
            child: ListView.builder(
              physics: ScrollPhysics(),
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: fruits.length,
              itemBuilder: (context,i){
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          "assets/images/apple.png",
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Text(fruits[i])
                    ],
                  ),
                );
              },
            ),
          ),
          ListView.builder(
            physics: ScrollPhysics(),
            shrinkWrap: true,
            itemCount: fruits.length,
            itemBuilder: (context,i){
              return Column(
                children: [
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: Image.asset(
                        "assets/images/apple.png",
                        height: 50,
                        width: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(fruits[i],style: TextStyle(fontWeight: FontWeight.bold),),

                    subtitle: Text("This is subtitle"),
                    trailing: Icon(Icons.more_horiz_sharp),
                  ),
                  Image.asset(
                    "assets/images/apple.png",
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
