import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_33/Cart.dart';
import 'package:flutter_application_33/HomePage.dart';
import 'Details.dart';
import 'AppData.dart';
import 'Menu.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  List<List<Meal>> orders = [];
  void orderPlace(Meal meal, int quantity) async {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please login first')));
    }

    setState(() {
      if (AppData.cartItems.isEmpty) {
        Text("No orders Yet!");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Cart")),
        body: Center(child: Text("Please log in first")),
      );
    }
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        title: Text("OrdersPage"),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('order')
            .where('userId', isEqualTo: currentUser.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          final orderDocs = snapshot.data!.docs;
          debugPrint("${orderDocs.length}");
          for (var i = 0; i < orderDocs.length; i++) {
            debugPrint("${orderDocs[i].data()}");
          }
          if (orderDocs.isEmpty) {
            return Center(child: Text("No orders yet"));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: orderDocs.length,
                  itemBuilder: (context, index) {
                    final doc = orderDocs[index];
                    final data = doc.data();
                    final meals = data['meals'] ?? [];
                    double total = 0;
                    for (var meal in meals) {
                      total += meal['price'] * meal['quantity'];
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order ${index + 1}",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        for (var meal in meals)
                          ListTile(
                            title: Text("Meal: ${meal['name']}"),
                            subtitle: Text("Quantity: ${meal['quantity']}"),
                            trailing: Text(
                              " EGP ${(meal['price'] * meal['quantity'])}",
                            ),
                          ),
                        Padding(
                          padding: EdgeInsets.all(12),
                          child: Text("Total = $total"),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
