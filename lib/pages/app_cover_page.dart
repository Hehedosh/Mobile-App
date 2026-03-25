import 'package:flutter/material.dart';

class AppCoverPage extends StatelessWidget {
  const AppCoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 40,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/app_cover.png',
                width: double.infinity, // Розтягуємо картинку
                height: 253,
                fit: BoxFit.contain,
              ),

              const SizedBox(
                height: 25,
              ),

              const Text(
                'Getting Things With ToDos',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              const Text(
                'Welcome to Getting Things With ToDos! Your journey to better productivity starts here',
                textAlign: TextAlign.center, // Змінив на center, бо на всю ширину виглядає краще
                style: TextStyle(
                  color: Color(0xFF929292),
                  fontSize: 18,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),

              const SizedBox(
                height: 63,
              ),

              GestureDetector(
                onTap: () {
                },
                child: Container(
                  width: double.infinity, // Розтягуємо кнопку на всю доступну ширину
                  height: 56,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD65858),
                  ),
                  child: const Center(
                    child: Text(
                      'Get Start',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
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