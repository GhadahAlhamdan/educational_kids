import 'package:educational_kids/feature/auth/controller/auth_controller.dart';
import 'package:educational_kids/feature/auth/controller/form_validation_controller.dart';
import 'package:educational_kids/feature/auth/screen/sign_up_screen.dart';
import 'package:educational_kids/feature/auth/widget/custom_button.dart';
import 'package:educational_kids/feature/auth/widget/text_field.dart';
import 'package:flutter/material.dart';
import '../widget/nav_bar.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthController authController = AuthController();
  final FormValidationController validController = FormValidationController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 60),
          child: Column(
            children: [
              const SizedBox(height: 50),

              // Top logo
              Image.asset(
                "assets/MENTAL ^up^.png",
                height: 55,
                width: 288,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),

              // Form
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      label: "Username",
                      controller: usernameController,
                      validator: validController.validateUsername,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      label: "Password",
                      controller: passwordController,
                      isPassword: true,
                      validator: validController.validatePassword,
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Roboto",
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    // Login button
                    CustomButton(
                      text: "GO",

                      backgroundColor: const Color(0xFFEB9F4A),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          authController
                              .login(
                                usernameController.text,
                                passwordController.text,
                              )
                              .then((success) {
                                if (success) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const NavBar(),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Invalid username or password",
                                      ),
                                    ),
                                  );
                                }
                              });
                        }
                      },
                    ),
                    const SizedBox(height: 40),

                    // Sign up link
                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account yet? ",
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SignUpScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "Sign up",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color.fromARGB(255, 131, 180, 151),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),

              // Bottom image
              Image.asset(
                "assets/intrologo.png",
                height: 300,
                width: 428,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
