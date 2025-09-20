import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomCourses extends StatelessWidget {
  final String courseTitle;
  final String crownsEarned;
  final String crownImg;
  final String container1Title;
  final String progressBar;
  final String lockIcon;
  final VoidCallback? onTap;

  const CustomCourses({
    super.key,
    required this.courseTitle,
    required this.crownsEarned,
    required this.crownImg,
    required this.container1Title,
    required this.progressBar,
    required this.lockIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top row
        Row(
          children: [
            Expanded(
              child: Text(
                courseTitle,
                style: GoogleFonts.roboto(
                  fontSize: 28,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Row(
              children: [
                Image.asset(crownImg, height: 27, width: 31),
                const SizedBox(width: 4),
                Image.asset(crownsEarned, height: 23, width: 54),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Two containers
        Row(
          children: [
            // First container (clickable)
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: onTap,
                  child: Container(
                    height: 227,
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE4E2E2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          container1Title,
                          style: GoogleFonts.roboto(
                            fontSize: 28,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Image.asset(
                          progressBar,
                          height: 27,
                          width: double.infinity,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Second container (locked)
            Expanded(
              child: Container(
                height: 227,
                margin: const EdgeInsets.only(left: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE4E2E2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Image.asset(lockIcon, height: 59, width: 47),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
