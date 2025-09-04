import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_33/AppData.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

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
        title: Text("Cart"),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('cart')
            .where('userId', isEqualTo: currentUser.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final cartDocs = snapshot.data!.docs;

          if (cartDocs.isEmpty) {
            return Center(child: Text("No items in your cart"));
          }

          double total = 0;
          for (var doc in cartDocs) {
            total += (doc['price'] ?? 0) * (doc['quantity'] ?? 0);
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cartDocs.length,
                  itemBuilder: (context, index) {
                    final doc = cartDocs[index];
                    return ListTile(
                      title: Text(
                        "Meal: ${doc['name']} (quantity :${doc['quantity']})",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("EGP ${doc['price'] * doc['quantity']}"),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.redAccent),
                            onPressed: () async {
                              await FirebaseFirestore.instance
                                  .collection('cart')
                                  .doc(doc.id)
                                  .delete();
                              AppData.cartItems.removeWhere(
                                (meal) => meal.name == doc['name'],
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${doc['name']} removed from cart",
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(
                      "Total: EGP $total",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 232, 92, 13),
                        foregroundColor: const Color.fromARGB(
                          255,
                          246,
                          242,
                          237,
                        ),
                      ),
                      onPressed: () async {
                        final currentUser = FirebaseAuth.instance.currentUser;
                        if (currentUser == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("please login first")),
                          );
                          return;
                        }

                        final meals = AppData.cartItems.map((meal) {
                          return {
                            'name': meal.name,
                            'price': meal.price,
                            'quantity': meal.quantity,
                            'total': meal.price * meal.quantity,
                          };
                        }).toList();

                        await FirebaseFirestore.instance
                            .collection('order')
                            .add({
                              'userId': currentUser.uid,
                              'meals': meals,
                              'created_at': FieldValue.serverTimestamp(),
                            });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Order placed successfully")),
                        );
                      },
                      child: Text("Place Order"),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
