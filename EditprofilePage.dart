import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_33/ProfilePage.dart';

class editProfilepage extends StatefulWidget {
  const editProfilepage({super.key});

  @override
  State<editProfilepage> createState() => _editProfilepageState();
}

class _editProfilepageState extends State<editProfilepage> {
  final Currentnamecontroller = TextEditingController();
  final Newnamecontroller = TextEditingController();
  final phoneNocontroller = TextEditingController();
  final currentUser = FirebaseAuth.instance.currentUser;

  void editdataProfile() async {
    if (currentUser == null) {
      return;
    }
    DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection('user')
        .doc(currentUser!.uid)
        .get();
    String CurrentName = userDoc.data() == null ? "" : userDoc['name'] ?? "";

    if (Currentnamecontroller.text.trim() != CurrentName) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Wrong Name")));
      return;
    }
    await FirebaseFirestore.instance
        .collection('user')
        .doc(currentUser!.uid)
        .set({
          'name': Newnamecontroller.text.trim(),
          'phoneNo': phoneNocontroller.text.trim(),
          'email': currentUser!.email,
        });
    await currentUser!.updateDisplayName(Newnamecontroller.text.trim());
    await currentUser!.reload();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Your information was updated succesfuly")),
    );

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Profilepage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        title: Text("Edit Profile"),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: Currentnamecontroller,
              decoration: InputDecoration(
                labelText: 'Current Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 90, 85, 85),
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: Newnamecontroller,
              decoration: InputDecoration(
                labelText: 'New Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 90, 85, 85),
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: phoneNocontroller,
              decoration: InputDecoration(
                labelText: 'My Mobile Number',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 90, 85, 85),
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 232, 92, 13),
                foregroundColor: const Color.fromARGB(255, 246, 242, 237),
              ),
              onPressed: editdataProfile,
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
