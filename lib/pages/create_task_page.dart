import 'package:flutter/material.dart';

class CreateTaskPage extends StatelessWidget {
  const CreateTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _buildTaskForm(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 196,
      decoration: const BoxDecoration(
        color: Color(0xD8D65858),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 20,
            top: 60,
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
              },
              child: const Icon(
                Icons.arrow_back,
                color: Color(0xFF060606),
                size: 30,
              ),
            ),
          ),
          const Center(
            child: Padding(
              padding: EdgeInsets.only(top: 40),
              child: Text(
                'CREATE TASK',
                style: TextStyle(
                  color: Color(0xFF060606),
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Inter',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskForm() {
    return Container(
      margin: const EdgeInsets.fromLTRB(30, 40, 30, 0),
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0x35D65858),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _buildInputField('Title'),
            const SizedBox(height: 20),
            _buildInputField('Description', maxLines: 12),
            const SizedBox(height: 20),
            _buildInputField(
              'Deadline (Optional)',
              icon: Icons.calendar_today_outlined,
            ),
            const SizedBox(height: 40),
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField(String hint, {int maxLines = 1, IconData? icon}) {
    return TextField(
      enabled: false,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Color(0xFF060606),
          fontFamily: 'Montserrat',
          fontSize: 19,
          fontWeight: FontWeight.w400,
        ),
        suffixIcon: icon != null ? Icon(icon, color: Colors.black54) : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF060606),
            width: 2,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFF060606),
            width: 2,
          ),
        ),
      ),
    );
  }

  Widget _buildAddButton() {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: const BoxDecoration(
        color: Color(0xFFD65858),
      ),
      child: const Center(
        child: Text(
          'ADD TO DO',
          style: TextStyle(
            color: Color.fromARGB(215, 255, 255, 255),
            fontSize: 20,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}