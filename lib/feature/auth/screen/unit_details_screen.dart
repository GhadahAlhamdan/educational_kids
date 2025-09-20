import 'package:educational_kids/feature/auth/widget/triCircleContainer.dart';
import 'package:flutter/material.dart';

class UnitDetailsScreen extends StatelessWidget {
  final String courseTitle;
  final String progressBar;
  final String crownIcon;
  final String crownsEarned;

  const UnitDetailsScreen({
    super.key,
    required this.courseTitle,
    required this.progressBar,
    required this.crownIcon,
    required this.crownsEarned,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF5F2),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Header container
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(172, 228, 227, 227),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          courseTitle,
                          style: const TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w400,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          Image.asset(
                            "assets/Group 1.png",
                            height: 27,
                            width: 60,
                          ),
                          const SizedBox(width: 15),
                          Image.asset(
                            "assets/Vector-3.png",
                            height: 25,
                            width: 28,
                          ),
                          const SizedBox(width: 8),
                          Image.asset("assets/213.png", height: 25, width: 43),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Unit container with horse
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 128,
                      width: 211,
                      decoration: BoxDecoration(
                        color: Color.fromARGB(172, 228, 227, 227),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Color.fromARGB(255, 198, 198, 198),
                          width: 4,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 50),
                            const Text(
                              "Unit 1",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Image.asset(
                                    progressBar,
                                    height: 20,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Image.asset(
                                  crownsEarned,
                                  height: 20,
                                  width: 50,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: -40,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Image.asset(
                          "assets/Beep Beep Horse.png",
                          height: 98,
                          width: 124,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              TriCircleContainer(
                images: [
                  "assets/Hands Pencil 1.png",
                  "assets/Hands Book.png",
                  "assets/Dayflow Bike.png",
                ],
                labels: ["Intro", "Phrases", "Travel"],
                isLocked: false,
                circleSize: 120,
              ),
              TriCircleContainer(isLocked: true, circleSize: 120),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
