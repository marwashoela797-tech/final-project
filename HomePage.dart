import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_33/AppData.dart';
import 'package:flutter_application_33/Cart.dart';
import 'package:flutter_application_33/HelpPage.dart';
import 'package:flutter_application_33/SettingPage.dart';
import 'package:flutter_application_33/orders.dart';
import 'package:flutter_application_33/EditprofilePage.dart';
import 'Details.dart';
import 'Form.dart';
import 'Login.dart';
import 'Menu.dart';
import 'profilePage.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'categories.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Meal> meals = [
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
      name: "Hawawshi",
      price: 40,
      desc: "  Crispy bread stuffed with spiced meat",
      image: "assets/images/Hawawshi.jpg",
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

  void _showDialog(String title, String message) {
    Color dialogColor = title == 'Success' ? Colors.green : Colors.red;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.check_circle, color: dialogColor),
            SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MenuPage()),
            );
          }
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CartPage()),
            );
          }
          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => OrdersPage()),
            );
          }
          if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Profilepage()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
              color: const Color.fromARGB(255, 232, 92, 13),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.restaurant_menu,
              color: const Color.fromARGB(255, 232, 92, 13),
            ),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.shopping_cart,
              color: const Color.fromARGB(255, 232, 92, 13),
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.receipt,
              color: const Color.fromARGB(255, 232, 92, 13),
            ),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              color: const Color.fromARGB(255, 232, 92, 13),
            ),
            label: 'Profile',
          ),
        ],
      ),
      backgroundColor: Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
        title: Text(
          "Home",
          style: TextStyle(fontSize: 30),
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      drawer: MyDrawer(),

      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.all(5),
            padding: EdgeInsets.all(5),
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              image: DecorationImage(
                image: AssetImage("assets/images/img1.webp"),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(30),
              ),
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Agoga Meals",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 246, 242, 237),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "A very delicious Egyptian Meals",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 246, 242, 237),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(10),
            child: Text(
              "Agoga Recommends",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/Menu');
                },
                child: Text(
                  "See Our Menu",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 246, 242, 237),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 250,
            child: GridView.builder(
              scrollDirection: Axis.horizontal,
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
                    elevation: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.asset(
                            meal.image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              Text(
                                meal.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                "Description:${meal.desc}",
                                style: TextStyle(fontSize: 10),
                              ),
                              Text(
                                "EGP ${meal.price}",
                                style: TextStyle(
                                  color: const Color.fromARGB(255, 232, 92, 13),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.all(10),
            child: Text(
              "Categories",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              InkWell(
                onTap: () {
                  List<Meal> Main_Dishes = meals
                      .where(
                        (meal) =>
                            meal.name.contains("molokhia") ||
                            meal.name.contains("beshamel") ||
                            meal.name.contains("mahshi"),
                      )
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryMealsPage(
                        categoryName: "Main Dishes",
                        categoryMeals: Main_Dishes,
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 80,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 246, 242, 237),
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(50),
                      padding: EdgeInsets.all(20),
                      child: Icon(
                        Icons.cake,
                        size: 40,
                        color: const Color.fromARGB(255, 126, 120, 120),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(17),
                      child: Text(
                        "Main Dishes>",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  List<Meal> Grills = meals
                      .where(
                        (meal) =>
                            meal.name.contains("kofta") ||
                            meal.name.contains("Hawawshi"),
                      )
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryMealsPage(
                        categoryName: "Grills",
                        categoryMeals: Grills,
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 80,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 246, 242, 237),
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(50),
                      padding: EdgeInsets.all(20),
                      child: Icon(
                        Icons.cake,
                        size: 40,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(17),
                      child: Text(
                        "Grills",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  List<Meal> desserts = meals
                      .where(
                        (meal) =>
                            meal.name.contains("bklawa") ||
                            meal.name.contains("konafa") ||
                            meal.name.contains("sweet_golash"),
                      )
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryMealsPage(
                        categoryName: "Desserts",
                        categoryMeals: desserts,
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 80,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 246, 242, 237),
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(50),
                      padding: EdgeInsets.all(20),
                      child: Icon(
                        Icons.cake,
                        size: 40,
                        color: const Color.fromARGB(255, 208, 124, 118),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(17),
                      child: Text(
                        "Desserts",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () {
                  List<Meal> drinks = meals
                      .where(
                        (meal) =>
                            meal.name.contains("strawberry_juice") ||
                            meal.name.contains("orange_juice"),
                      )
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryMealsPage(
                        categoryName: "Drinks",
                        categoryMeals: drinks,
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 80,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 246, 242, 237),
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(50),
                      padding: EdgeInsets.all(20),
                      child: Icon(
                        Icons.cake,
                        size: 40,
                        color: const Color.fromARGB(255, 115, 182, 212),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(17),
                      child: Text(
                        "Drinks",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  List<Meal> Oriental_Dishes = meals
                      .where(
                        (meal) =>
                            meal.name.contains("koshary") ||
                            meal.name.contains("taameya_falafel") ||
                            meal.name.contains("foul") ||
                            meal.name.contains("baladi_bread"),
                      )
                      .toList();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CategoryMealsPage(
                        categoryName: "Oriental Dishes",
                        categoryMeals: Oriental_Dishes,
                      ),
                    ),
                  );
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 80,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 246, 242, 237),
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      margin: EdgeInsets.all(50),
                      padding: EdgeInsets.all(20),
                      child: Icon(
                        Icons.cake,
                        size: 40,
                        color: const Color.fromARGB(255, 218, 158, 67),
                      ),
                    ),
                    Container(
                      alignment: Alignment.centerLeft,
                      padding: EdgeInsets.all(17),
                      child: Text(
                        "Oriental Dishes",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MyDrawer extends StatelessWidget {
  final user = FirebaseAuth.instance.currentUser;
  late bool isEmailVerified;

  List<String> cartItems = [];
  List<String> orders = [];

  @override
  void initState() {
    isEmailVerified = user?.emailVerified ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      child: Container(
        color: const Color.fromARGB(255, 227, 200, 216),
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(
                user!.displayName ?? '',
                style: TextStyle(
                  color: const Color.fromARGB(255, 246, 242, 237),
                ),
              ),
              accountEmail: Text(
                user!.email ?? '',
                style: TextStyle(
                  color: const Color.fromARGB(255, 246, 242, 237),
                ),
              ),
              currentAccountPicture: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset("assets/images/img1.webp", fit: BoxFit.fill),
              ),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 232, 92, 13),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.home,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Home",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.restaurant_menu,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Menu",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MenuPage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.shopping_cart,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Cart",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartPage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.receipt,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Orders",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => OrdersPage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.person,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Profile",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Profilepage()),
                );
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(
                Icons.settings,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Settings",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Settingpage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.help,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Help & Support",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Helppage()),
                );
              },
            ),
            SizedBox(height: 4),
            ListTile(
              leading: Icon(
                Icons.logout,
                color: const Color.fromARGB(255, 156, 139, 117),
              ),
              title: Text(
                "Logout",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 156, 139, 117),
                ),
              ),
              onTap: () {
                FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, '/Login');
              },
            ),
          ],
        ),
      ),
    );
  }
}
