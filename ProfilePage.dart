import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'EditprofilePage.dart';

class Profilepage extends StatefulWidget {
  const Profilepage({super.key});

  @override
  State<Profilepage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<Profilepage> {
  final currentUser = FirebaseAuth.instance.currentUser;
  String email = "";
  String name = "";
  String phoneNo = "";

  @override
  void initState() {
    super.initState();
    loadedData();
  }

  void loadedData() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      return;
    }

    final docRef = FirebaseFirestore.instance
        .collection('user')
        .doc(currentUser.uid);
    final doc = await docRef.get();
    if (doc.exists) {
      setState(() {
        email = doc['email'] ?? currentUser.email ?? "";
        name = doc['name'] ?? currentUser.displayName ?? "";
        phoneNo = doc['phoneNo'] ?? "";
      });
    } else {
      await docRef.set({
        'email': currentUser.email,
        'name': currentUser.displayName ?? "",
        'phoneNo': "",
      });
      setState(() {
        email = currentUser.email!;
        name = currentUser.displayName ?? "";
        phoneNo = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        title: Text("My Profile Page"),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: Padding(
        padding: EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 50,
              width: 50,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/images/img1.webp",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              " Email : $email",
              style: TextStyle(
                fontSize: 18,
                color: Color.fromARGB(255, 126, 120, 120),
              ),
            ),
            SizedBox(height: 10),
            Text(
              " Name : $name",
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 126, 120, 120),
              ),
            ),
            SizedBox(height: 10),
            Text(
              " Mobile Number : $phoneNo",
              style: TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 126, 120, 120),
              ),
            ),

            Row(
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => editProfilepage(),
                      ),
                    );
                  },
                  child: Text("Edit Profile"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
