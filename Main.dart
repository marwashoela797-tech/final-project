import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_33/Cart.dart';
import 'package:flutter_application_33/EditprofilePage.dart';
import 'package:flutter_application_33/orders.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'EditprofilePage.dart';
import 'Details.dart';
import 'Login.dart';
//import 'Logout.dart';
import 'Menu.dart';
import 'HomePage.dart';
import 'package:flutter/material.dart';
import 'Form.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'SplashScreen.dart';
import 'profilePage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized;
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyCBTKND6d5e6hMA3c9V5C4Teo4GsA8OaGY',
      appId: '1:129276699585:android:fcc2711c6674d890d94540',
      messagingSenderId: '129276699585',
      projectId: 'flutter-a9ab0',
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/splash",
      routes: {
        "/splash": (context) => Splashscreen(),
        "/Login": (context) => LoginScreen(),
        "/Form": (context) => InputScreen(),
        "/Home": (context) => HomePage(),
        "/Menu": (context) => MenuPage(),
        "/cart": (context) => CartPage(),
        "/order": (context) => OrdersPage(),
        "/Editprofile": (context) => Profilepage(),
      },
    );
  }
}
