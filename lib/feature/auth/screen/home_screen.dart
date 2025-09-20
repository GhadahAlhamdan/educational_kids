import 'package:educational_kids/feature/auth/widget/custom_courses.dart';
import 'package:flutter/material.dart';
import 'unit_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        physics: const BouncingScrollPhysics(),
        children: [
          const SizedBox(height: 20),
          // here are the containers of courses using custom_courses
          CustomCourses(
            courseTitle: "Logical reasoning",
            crownImg: "assets/Vector.png",
            crownsEarned: "assets/Crowns_earned.png",
            container1Title: "Unit 1",
            progressBar: "assets/Completion.png",
            lockIcon: "assets/Vector-2.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UnitDetailsScreen(
                    courseTitle: "Logical reasoning",
                    progressBar: "assets/Completion.png",
                    crownIcon: "assets/Vector.png",
                    crownsEarned: "assets/Crowns_earned.png",
                  ),
                ),
              );
            },
          ),

          CustomCourses(
            courseTitle: "Artistic thinking",
            crownImg: "assets/Vector.png",
            crownsEarned: "assets/Crowns earned-2.png",
            container1Title: "Unit 1",
            progressBar: "assets/Completion-2.png",
            lockIcon: "assets/Vector-2.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UnitDetailsScreen(
                    courseTitle: "Artistic thinking",
                    progressBar: "assets/Completion-2.png",
                    crownIcon: "assets/Vector.png",
                    crownsEarned: "assets/Crowns earned-2.png",
                  ),
                ),
              );
            },
          ),

          CustomCourses(
            courseTitle: "Verbal skills",
            crownImg: "assets/Vector.png",
            crownsEarned: "assets/Crowns earned-3.png",
            container1Title: "Unit 1",
            progressBar: "assets/Completion-3.png",
            lockIcon: "assets/Vector-2.png",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => UnitDetailsScreen(
                    courseTitle: "Verbal skills",
                    progressBar: "assets/Completion-3.png",
                    crownIcon: "assets/Vector.png",
                    crownsEarned: "assets/Crowns earned-3.png",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
