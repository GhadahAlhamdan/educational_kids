import 'package:educational_kids/feature/auth/screen/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Color(0xFFFBF5F2),
      ),
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
