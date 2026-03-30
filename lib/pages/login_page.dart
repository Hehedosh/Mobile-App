import 'package:flutter/material.dart';
import '../components/custom_text_field.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 34),
            child: Column(
              children: [
                const SizedBox(height: 80),
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 9),
                Image.asset(
                  'assets/images/login.png',
                  width: 141,
                  height: 142,
                ),
                const SizedBox(height: 36),
                
                const CustomTextField(
                  labelText: "Enter Your Full Name",
                ),
                const SizedBox(height: 25), 
                
                const CustomTextField(
                  labelText: "Enter Password",
                  isObscure: true, 
                ),
                const SizedBox(height: 65),
                _buildLoginButton(context), 
                const SizedBox(height: 28),
                _buildSignUpRedirect(context), 
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
      },
      child: Container(
        width: 288,
        height: 56,
        color: const Color(0xFFD65858),
        child: const Center(
          child: Text(
            'LOGIN',
            style: TextStyle(
              color: Colors.white, 
              fontSize: 20, 
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignUpRedirect(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/signup');
      },
      child: const Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'Don’t have An Account? ', 
              style: TextStyle(
                color: Colors.black, 
                fontSize: 14,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              )
            ),
            TextSpan(
              text: 'Sign Up', 
              style: TextStyle(
                color: Color(0xFFD65858), 
                fontSize: 14,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              )
            ),
          ],
        ),
      ),
    );
  }
}