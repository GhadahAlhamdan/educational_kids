import 'package:flutter/material.dart';

class TriCircleContainer extends StatelessWidget {
  final List<String>? images; // images inside circles (for unlocked)
  final List<String>? labels; // labels under circles (for unlocked)
  final bool isLocked; // true if locked
  final double circleSize;

  const TriCircleContainer({
    super.key,
    this.images,
    this.labels,
    this.isLocked = false,
    this.circleSize = 90,
  });

  @override
  Widget build(BuildContext context) {
    // Helper to build single circle
    Widget buildCircle({String? image, String? label}) {
      return Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Circle background
              Container(
                height: circleSize,
                width: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color.fromARGB(255, 198, 198, 198),
                    width: 10,
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(114, 191, 199, 1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isLocked
                        ? Image.asset(
                            "assets/Vector-2.png", // lock icon
                            height: circleSize * 0.5,
                            width: circleSize * 0.5,
                          )
                        : Image.asset(
                            image!,
                            height: circleSize * 0.6,
                            width: circleSize * 0.6,
                          ),
                  ),
                ),
              ),

              // Crown (always shown for both locked & unlocked)
              Positioned(
                right: -5,
                bottom: -30,
                top: circleSize * 0.25,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset("assets/Vector.png", height: 27, width: 31),
                    if (!isLocked) // show number only if unlocked
                      const Text(
                        "1",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          // Label (only for unlocked)
          if (!isLocked && label != null) ...[
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ],
      );
    }

    return Column(
      children: [
        buildCircle(image: images?[0], label: labels?[0]),
        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildCircle(image: images?[1], label: labels?[1]),
            const SizedBox(width: 20),
            buildCircle(image: images?[2], label: labels?[2]),
          ],
        ),
      ],
    );
  }
}
