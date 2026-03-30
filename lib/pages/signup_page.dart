import 'package:flutter/material.dart';
import '../components/custom_text_field.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                const SizedBox(height: 100),
                const Text(
                  'Welcome To Onboard!',
                  style: TextStyle(
                    fontSize: 24, 
                    fontWeight: FontWeight.bold, 
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Let’s Help To Meet Up Your Tasks.',
                  style: TextStyle(
                    color: Color(0xFFA7A6A6), 
                    fontSize: 14,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 69),
                
                const CustomTextField(
                  labelText: 'Enter Your Full Name',
                ),
                const SizedBox(height: 38),

                const CustomTextField(
                  labelText: 'Enter Your Email', 
                ),
                const SizedBox(height: 38),

                const CustomTextField(
                  labelText: 'Enter Password', 
                  isObscure: true,           
                ),

                const SizedBox(height: 67),
                _buildRegisterButton(context), 
                const SizedBox(height: 22),
                _buildSignInRedirect(context), 
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
      },
      child: Container(
        width: double.infinity, 
        height: 56,
        color: const Color(0xFFD65858),
        child: const Center(
          child: Text(
            'REGISTER',
            style: TextStyle(
              color: Colors.white, 
              fontSize: 20, 
              fontFamily: 'Inter',
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInRedirect(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: const Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: 'Already Have An Account? ', 
              style: TextStyle(
                color: Colors.black, 
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: 'Sign In', 
              style: TextStyle(
                color: Color(0xFFD65858), 
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}