import 'package:flutter/material.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF5F2),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Top container
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromRGBO(229, 229, 229, 0.8),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child: Text(
                      "Challenges",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w400,
                        fontFamily: "Roboto",
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // First image
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Image.asset(
                  "assets/Frame 8.png",
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 25),

              // "Achievements" text after first image
              Padding(
                padding: const EdgeInsets.only(left: 35),
                child: const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Achievements",
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: "Roboto",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              //  three images stacked after achievments text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    Image.asset(
                      "assets/Frame 9.png",
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    Image.asset(
                      "assets/Frame 10.png",
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    // Last image with ball image inside
                    Stack(
                      children: [
                        Image.asset(
                          "assets/Frame 9-2.png",
                          height: 120,
                          fit: BoxFit.contain,
                        ),
                        Positioned(
                          left: -10,
                          top: 13,
                          child: Image.asset(
                            "assets/Pebble People Basketball.png",
                            height: 90,
                            width: 140,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
