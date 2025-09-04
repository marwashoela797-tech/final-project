import 'package:flutter/material.dart';

class Helppage extends StatefulWidget {
  const Helppage({super.key});

  @override
  State<Helppage> createState() => _HelppageState();
}

class _HelppageState extends State<Helppage> {
  @override
  Widget build(BuildContext context) {
        return Scaffold(
       backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        appBar: AppBar(
         backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        ),
        body: Center(
          child: Text("Help & Support page"),
        ),
    );
  }
}