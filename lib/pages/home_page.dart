import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 40,
            ),

            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 26,
              ),
              child: Text(
                'Dashboard',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(
              height: 38,
            ),

            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 26,
              ),
              child: Text(
                'Today’s Task',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(
              height: 38,
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                ),
                children: [
                  _buildTaskItem('Learning programming', '2 PM'),
                  const SizedBox(
                    height: 33,
                  ),
                  _buildTaskItem('Learn how to cook', '3 PM'),
                  const SizedBox(
                    height: 33,
                  ),
                  _buildTaskItem('Playing Cricket', '5 PM'),
                ],
              ),
            ),

            Container(
              width: double.infinity,
              height: 54,
              color: const Color(0xFFF6EDED),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  const Icon(
                    Icons.home,
                    color: Color(0xFFD65858),
                    size: 28,
                  ),

                  GestureDetector(
                    onTap: () {
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: const BoxDecoration(
                        color: Color.fromRGBO(158, 158, 158, 1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),

                  const Icon(
                    Icons.settings,
                    color: Colors.grey,
                    size: 28,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskItem(String title, String time) {
    return Container(
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0x35D65858),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0x0CD65858),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
        ),
        child: Row(
          children: [
            Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.black,
                  width: 2,
                ),
              ),
            ),
            
            const SizedBox(
              width: 15,
            ),
            
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 19,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            Text(
              time,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 13,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}