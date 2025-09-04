import 'Form.dart';
import 'package:flutter/material.dart';

class Splashscreen extends StatelessWidget {
  const Splashscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 200, 216),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.restaurant_menu,
                    color: const Color.fromARGB(255, 232, 92, 13),
                    size: 32,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Agoga's Meals",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 246, 242, 237),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),

              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color.fromARGB(255, 232, 92, 13),
                ),
                child: ClipOval(
                  child: Image.asset(
                    "assets/images/koshary.jpg",
                    width: 180,
                    height: 180,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 30),

              Text(
                "Traditional Egyptain Dishes You'll Love!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromARGB(255, 246, 242, 237),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
             SizedBox(height: 12),

               Text(
                "Egyption Food, Egyption Soul",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color.fromARGB(255, 246, 242, 237),
                  fontSize: 14,
                ),
              ),
             SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 232, 92, 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => InputScreen()),
                    );
                  },
                  child: Text(
                    "GET STARTED",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 246, 242, 237),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
