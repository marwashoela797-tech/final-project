import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_33/HomePage.dart';
import 'Details.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MenuPage extends StatefulWidget {
  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  List<Meal> meals = [];
  final CollectionReference mealsCollection = FirebaseFirestore.instance
      .collection('meals');

  @override
  void initState() {
    super.initState();
    initializeMeals();
  }

  bool mealIsAdded = false;

  void initializeMeals() async {
    await addDefaultMeals();
    fetchMealsFromFirebase();
  }

  Future<void> addDefaultMeals() async {
    List<Meal> defaultMeals = [
          Meal(
      name: "bklawa",
      price: 80,
      desc: "  sweet pastry with nuts and honey",
      image: "assets/images/bklawa.jpg",
    ),
      Meal(
      name: "sweet_golash",
      price: 90,
      desc: "  crispy pastry layers with syrup",
      image: "assets/images/sweet_golash.jpg",
    ),
      Meal(
      name: "konafa",
      price: 85,
      desc: "  shredded pastry with syrup",
      image: "assets/images/konafa.jpg",
    ),
      Meal(
      name: "kofta",
      price: 250,
      desc: "  grilled minced meat skewers",
      image: "assets/images/kofta.jpg",
    ),
      Meal(
      name: "taameya_falafel",
      price: 15,
      desc: "  fried patties of fava beans",
      image: "assets/images/taameya_falafel.jpg",
    ),
      Meal(
      name: "foul",
      price: 20,
      desc: "  stewed fava beans with spices",
      image: "assets/images/foul.jpg",
    ),
      Meal(
      name: "baladi_bread",
      price: 5,
      desc: "  traditional egyptian flatbread",
      image: "assets/images/baladi_bread.jpg",
    ),
      Meal(
      name: "orange_juice",
      price: 65,
      desc: "  fresh squeezed orange juice",
      image: "assets/images/orange_juice.jpg",
    ),
      Meal(
      name: "strawberry_juice",
      price: 65,
      desc: "  fresh blended strawberry drink",
      image: "assets/images/strawberry_juice.jpg",
    ),
      Meal(
        name: "beshamel",
        price: 200,
        desc: "  creamy & rich",
        image: "assets/images/beshamel.jpg",
      ),
      Meal(
        name: "hawawshi",
        price: 40,
        desc: "  Crispy bread stuffed with spiced meat",
        image: "assets/images/hawawshi.jpg",
      ),
      Meal(
        name: "koshary",
        price: 50,
        desc: "  Traditional Egyptian Koshary with crispy onions",
        image: "assets/images/koshary.jpg",
      ),
      Meal(
        name: "mahshi",
        price: 180,
        desc: "  Stuffed vine leaves and vegetables with herbs",
        image: "assets/images/mahshi.jpg",
      ),
      Meal(
        name: "molokhia",
        price: 100,
        desc: "green Molokhia with rice and chicken",
        image: "assets/images/molokhia.jpg",
      ),
    ];

    for (var meal in defaultMeals) {
      final query = await mealsCollection
          .where('name', isEqualTo: meal.name)
          .get();
      if (query.docs.isEmpty) {
        mealsCollection.add({
          'name': meal.name,
          'price': meal.price,
          'desc': meal.desc,
        });
      }
    }
  }

  void fetchMealsFromFirebase() async {
    var snapshot = await mealsCollection.get();
    List<Meal> loadedMeals = [];
    for (var doc in snapshot.docs) {
      var data = doc.data() as Map<String, dynamic>;
      String imageAsset = "assets/images/${data['name']}.jpg";
      loadedMeals.add(
        Meal(
          name: data['name'] ?? '',
          price: (data['price'] ?? 0).toDouble(),
          desc: data['desc'] ?? '',
          image: imageAsset,
        ),
      );
    }
    setState(() {
      meals = loadedMeals;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        title: Text("Menu"),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: MealSearchDelegate());
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    meals.sort((a, b) => a.price.compareTo(b.price));
                  });
                },
                child: Text("Sort by Price"),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    meals = meals.where((meal) => meal.price < 100).toList();
                  });
                },
                child: Text("Filter < 100"),
              ),
            ],
          ),

          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(2),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 10,
                childAspectRatio: 2,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Details(meal: meal),
                      ),
                    );
                  },
                  child: Card(
                    color: const Color.fromARGB(255, 246, 242, 237),
                    elevation: 3,
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 150,
                            width: double.infinity,
                            child: Image.asset(meal.image, fit: BoxFit.cover),
                          ),
                          SizedBox(height: 7),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  meal.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Color.fromARGB(255, 126, 120, 120),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Description: ${meal.desc}",
                                  style: TextStyle(
                                    color: Color.fromARGB(255, 126, 120, 120),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "EGP ${meal.price}",
                                  style: TextStyle(
                                    color: const Color.fromARGB(
                                      255,
                                      232,
                                      92,
                                      13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Meal {
  final String name;
  final double price;
  final String desc;
  final String image;
  int quantity;

  Meal({
    required this.name,
    required this.price,
    required this.desc,
    required this.image,
    this.quantity = 1,
  });
}

Meal? selectedMeal;

class MealSearchDelegate extends SearchDelegate {
  final CollectionReference mealsCollection = FirebaseFirestore.instance
      .collection('meals');
  Meal? selectedMeal;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    if (selectedMeal == null) {
      return Text("Select a Meal");
    } else {
      return Card(
        margin: EdgeInsets.all(13),
        child: Column(
          children: [
            Text(
              selectedMeal!.name,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 3),
            Text("EGP : ${selectedMeal!.price}"),
            Text("Description : ${selectedMeal!.desc}"),
          ],
        ),
      );
    }
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: mealsCollection.snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error : ${snapshot.error}"));
        }

        final docs = snapshot.data?.docs ?? [];

        List<Meal> meals = docs.map((doc) {
          return Meal(
            name: doc.get('name'),
            price: (doc.get('price')).toDouble(),
            desc: doc.get('desc'),
            image: "assets/images/${doc.get('name')}.jpg",
          );
        }).toList();

        final ListToShow = query.isEmpty
            ? meals
            : meals.where((meal) {
                return meal.name.toLowerCase().contains(query.toLowerCase());
              }).toList();

        return ListView.builder(
          itemCount: ListToShow.length,
          itemBuilder: (context, i) {
            final meal = ListToShow[i];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Details(meal: meal)),
                );
              },
              child: Card(
                child: ListTile(
                  leading: Image.asset(
                    meal.image,
                    width: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(meal.name),
                  subtitle: Text("EGP ${meal.price}"),
                  trailing: Text(meal.desc),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
