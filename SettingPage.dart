import 'package:flutter/material.dart';

class Settingpage extends StatefulWidget {
  const Settingpage({super.key});

  @override
  State<Settingpage> createState() => _SettingpageState();
}

class _SettingpageState extends State<Settingpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        appBar: AppBar(
          //title:Text("Setting Page"),
         backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        ),
        body: Center(
          child: Text("setting page"),
        ),
    );
  }
}