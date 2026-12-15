import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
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
      body: ListView.builder(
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
    );
  }
}
