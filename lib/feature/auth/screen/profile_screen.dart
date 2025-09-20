import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBF5F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(229, 229, 229, 0.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // User info + photo row
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left side: Username, email, joined info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Nidhi Pandya",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          const Text(
                            "Nidhi12",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Image.asset(
                                "assets/fa6-solid_clock.png",
                                height: 15,
                                width: 15,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                "joined March 2022",
                                style: TextStyle(fontSize: 15),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Right side: user photo
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: const DecorationImage(
                          image: AssetImage("assets/Ellipse 1.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Image.asset("assets/Line 1.png"),

                    SizedBox(height: 20),
                    Image.asset("assets/Frame 1.png"),
                    const SizedBox(height: 20),
                    const Align(
                      alignment: Alignment.centerLeft,

                      child: Text(
                        "Statistics",
                        style: TextStyle(
                          fontFamily: "Roboto",
                          fontSize: 30,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      children: [
                        SizedBox(width: 15),
                        Image.asset(
                          "assets/Frame 2.png",
                          width: 179,
                          height: 61,
                        ),
                        SizedBox(width: 15),
                        Image.asset(
                          "assets/Frame 3.png",
                          width: 179,
                          height: 61,
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    Row(
                      children: [
                        SizedBox(width: 15),
                        Image.asset(
                          "assets/Frame 5.png",
                          width: 179,
                          height: 61,
                        ),
                        SizedBox(width: 15),
                        Image.asset(
                          "assets/Frame 4.png",
                          width: 179,
                          height: 61,
                        ),
                      ],
                    ),

                    SizedBox(height: 30),

                    Row(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Friends",
                            style: TextStyle(
                              fontFamily: "Roboto",
                              fontSize: 30,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "ADD FRIENDS",
                          style: TextStyle(
                            color: Color(0xFF02A1FB),
                            fontFamily: "Roboto",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Stack(
                      alignment: Alignment.center,
                      children: [
                        // Background photo
                        Image.asset(
                          "assets/Frame 6.png",
                          width: 377,
                          height: 156,
                          fit: BoxFit.cover,
                        ),

                        // First line
                        Positioned(
                          top: 33,
                          left: 0,
                          right: 0,
                          child: Row(
                            children: [
                              const SizedBox(width: 8),
                              Container(
                                width: 369 / 2,
                                height: 4,
                                color: Colors.blue,
                              ),
                              Container(
                                width: 369 / 2,
                                height: 4,
                                color: const Color(0xFFE9E8E8),
                              ),
                            ],
                          ),
                        ),

                        // Second line
                        Positioned(
                          bottom: 60,
                          child: Container(
                            width: 370,
                            height: 4,
                            color: const Color(0xFFE9E8E8),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    Image.asset("assets/Frame 7.png"),

                    SizedBox(height: 40),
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
