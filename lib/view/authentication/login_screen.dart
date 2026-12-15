import 'dart:math';

import 'package:ai39c/constants/app_images.dart';
import 'package:ai39c/constants/colors.dart';
import 'package:ai39c/view/authentication/forget_password_screen.dart';
import 'package:ai39c/view/authentication/registration_screen.dart';
import 'package:ai39c/view/authentication/widgets/social_media_card.dart';
import 'package:ai39c/view/dashboard/dashboard_screen.dart';
import 'package:ai39c/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool checked = false;

  bool visibility = true;

  saveData(String userId) async{
    // Obtain shared preferences.
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('userId', userId);

  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          // mainAxisAlignment: MainAxisAlignment.start,
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sign in",
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "It was popularized in 1960 with the release of letraset",
              style: TextStyle(color: Colors.grey, fontSize: 20),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: SocialMediaCard(label: "Facebook", imagePath: fbImage),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: SocialMediaCard(
                    label: "Google",
                    imagePath: "assets/images/google (2).png",
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Text("OR"),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey)),
              ],
            ),

            SizedBox(height: 40),
            // Text("Email"),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              // maxLines: 5,
              decoration: InputDecoration(
                hint: Text("abc@gmail.com"),
                // prefixIcon: Icon(Icons.email),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            SizedBox(height: 20),

            TextFormField(
              controller: passwordController,
              keyboardType: TextInputType.text,
              obscureText: visibility,
              decoration: InputDecoration(
                hint: Text("*******"),
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      visibility = !visibility;
                    });
                  },

                  icon: Icon(
                    (visibility == true)
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ForgetPasswordScreen(),
                    ),
                  );
                },
                    child: Text("Forget Password")),
              ],
            ),

            vm.loading == true
                ? CircularProgressIndicator()
                : SizedBox(
                    height: 50,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {
                        final success = await vm.login(
                          emailController.text,
                          passwordController.text,
                        );
                        if (success) {
                          // Navigator.push(context, route)

                          saveData(vm.userId ?? "");
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DashboardScreen(),
                            ),
                          );

                        } else {
                          Fluttertoast.showToast(
                            msg:  vm.error ?? "",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.CENTER,
                            timeInSecForIosWeb: 1,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0,
                          );
                        }
                      },
                      child: Text("Sign In"),
                    ),
                  ),

            TextButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RegistrationScreen(),
                ),
              );
            },
                child:Text("Don't have an account? Signup"))
          ],
        ),
      ),
      // bottomNavigationBar: ,
      // floatingActionButton: ,
      // drawer: ,
    );
  }
}
