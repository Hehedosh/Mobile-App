import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/app_cover_page.dart';
import 'package:flutter_application_1/pages/signup_page.dart';
import 'package:flutter_application_1/pages/login_page.dart';
import 'package:flutter_application_1/pages/home_page.dart';
import 'package:flutter_application_1/pages/create_task_page.dart';
import 'package:flutter_application_1/pages/settings_page.dart';
import 'package:flutter_application_1/pages/terms_page.dart';
import 'package:flutter_application_1/pages/tab_bar.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ToDos App',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFD65858),
        fontFamily: 'Inter',
      ),
       initialRoute: '/', 
      routes: {
        '/': (context) => const AppCoverPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/main': (context) => const CustomBottomNavigationBar(), 
        '/createTask': (context) => const CreateTaskPage(),
        '/settings': (context) => const SettingsPage(),
        '/terms': (context) => const TermsOfServicePage(),
      },
    );
  }
}