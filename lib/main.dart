import 'package:ai39c/repository/product_repo.dart';
import 'package:ai39c/repository/product_repo_impl.dart';
import 'package:ai39c/repository/user_repo.dart';
import 'package:ai39c/repository/user_repo_impl.dart';
import 'package:ai39c/view/authentication/registration_screen.dart';
import 'package:ai39c/view/dashboard/dashboard_screen.dart';
import 'package:ai39c/view/profile/card_screen.dart';
import 'package:ai39c/view/authentication/login_screen.dart';
import 'package:ai39c/view/profile/profile_screen.dart';
import 'package:ai39c/view/splash_screen.dart';
import 'package:ai39c/viewmodel/product_view_model.dart';
import 'package:ai39c/viewmodel/user_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(create: (_) => UserRepoImpl()),

        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(userRepo: context.read<UserRepo>()),
        ),

        Provider<ProductRepo>(create: (_) => ProductRepoImpl()),

        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(productRepo: context.read<ProductRepo>()),
        ),




      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          appBarTheme: AppBarThemeData(backgroundColor: Colors.white),
        ),
        home: SplashScreen(),
      ),
    );
  }
}
