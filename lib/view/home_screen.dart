import 'package:ai39c/viewmodel/product_view_model.dart';
import 'package:ai39c/viewmodel/user_view_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProduct();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductViewModel>();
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
              itemBuilder: (context, i) {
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
                      Text(fruits[i]),
                    ],
                  ),
                );
              },
            ),
          ),

          vm.loading
              ? CupertinoActivityIndicator()
              : vm.allProduct == null
              ? Text("No Product to display")
              : ListView.builder(
                  physics: ScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: vm.allProduct!.length,
                  itemBuilder: (context, i) {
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
                          title: Text(
                            vm.allProduct![i].name,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(vm.allProduct![i].description),
                          trailing: Icon(Icons.more_horiz_sharp),
                        ),
                        Image.asset("assets/images/apple.png"),
                      ],
                    );
                  },
                ),
        ],
      ),
    );
  }
}
