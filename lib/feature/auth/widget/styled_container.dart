import 'package:flutter/material.dart';

class StyledContainer extends StatelessWidget implements PreferredSizeWidget {
  final Widget child;
  final double height;

  const StyledContainer({super.key, required this.child, this.height = 70});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: height,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          color: Color.fromRGBO(229, 229, 229, 0.8), // fixed background color
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(5),
            bottomRight: Radius.circular(5),
          ),
        ),
        alignment: Alignment.center, // center child
        child: child,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
