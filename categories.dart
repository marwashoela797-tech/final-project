import 'package:flutter/material.dart';
import 'HomePage.dart';
import 'Details.dart';
import 'Menu.dart';

class CategoryMealsPage extends StatelessWidget {
  final String categoryName;
  final List<Meal> categoryMeals;

  const CategoryMealsPage({
    super.key,
    required this.categoryName,
    required this.categoryMeals,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      appBar: AppBar(
        title: Text(categoryName),
        backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      ),
      body: ListView.builder(
        itemCount: categoryMeals.length,
        itemBuilder: (context, index) {
          final meal = categoryMeals[index];
          return ListTile(
            leading: Image.asset(meal.image, width: 50, fit: BoxFit.cover),
            title: Text(meal.name),
            subtitle: Text("EGP ${meal.price}"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Details(meal: meal)),
              );
            },
          );
        },
      ),
    );
  }
}
