import 'package:flutter_application_33/Cart.dart';
import 'HomePage.dart';
import 'package:flutter/material.dart';
import 'Menu.dart';
import 'AppData.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Details extends StatefulWidget {
  final Meal meal;
  const Details({super.key, required this.meal});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  late Meal meal;
  int quantity = 1;

  @override
  void initState() {
    super.initState();
    meal = widget.meal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        title: Text("Details"),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(meal.image, height: 250, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("${meal.name}"),
                  SizedBox(height: 7, width: 15),
                  Text("${meal.price}"),
                  SizedBox(height: 7),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          setState(() {
                            if (quantity > 1) {
                              quantity--;
                            }
                          });
                        },
                        icon: Icon(Icons.remove),
                      ),
                      Text("$quantity"),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        icon: Icon(Icons.add),
                      ),
                      SizedBox(width: 13, height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            232,
                            92,
                            13,
                          ),
                          foregroundColor: const Color.fromARGB(
                            255,
                            246,
                            242,
                            237,
                          ),
                        ),
                        onPressed: () async {
                          setState(() {
                            final index = AppData.cartItems.indexWhere(
                              (item) => item.name == meal.name,
                            );
                            if (index != -1) {
                              AppData.cartItems[index].quantity += quantity;
                            } else {
                              AppData.cartItems.add(
                                Meal(
                                  name: meal.name,
                                  price: meal.price,
                                  image: meal.image,
                                  desc: meal.desc,
                                  quantity: quantity,
                                ),
                              );
                            }
                          });
                          await CartItems().addtocart(meal, quantity);

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => CartPage()),
                          );
                        },
                        child: Text("Add to cart"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartItems {
  final CollectionReference cartItems = FirebaseFirestore.instance.collection(
    'cart',
  );
  final User? currentUser = FirebaseAuth.instance.currentUser;

  Future<void> addtocart(Meal meal, int quantity) async {
    if (currentUser == null) {
      print('Please login first');
      return;
    }

    try {
      final snapshot = await cartItems
          .where('userId', isEqualTo: currentUser!.uid)
          .where('name', isEqualTo: meal.name)
          .get();
      if (snapshot.docs.isNotEmpty) {
        final docId = snapshot.docs.first.id;
        await cartItems.doc(docId).update({'quantity': quantity});
      } else {
        await cartItems.add({
          'userId': currentUser!.uid,
          'name': meal.name,
          'price': meal.price,
          'quantity': quantity,
          'created_at': FieldValue.serverTimestamp(),
        });
      }
      print("Item add to firestore database successfuly");
    } on FirebaseException catch (e) {
      debugPrint("error: $e");
    }
  }
}
