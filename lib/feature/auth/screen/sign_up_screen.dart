import 'package:educational_kids/feature/auth/controller/auth_controller.dart';
import 'package:educational_kids/feature/auth/controller/form_validation_controller.dart';
import 'package:educational_kids/feature/auth/widget/custom_button.dart';
import 'package:educational_kids/feature/auth/widget/nav_bar.dart';
import 'package:educational_kids/feature/auth/widget/text_field.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final AuthController authController = AuthController();
  final FormValidationController validController = FormValidationController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Image.asset(
              "assets/MENTAL ^up^.png",
              height: 55,
              width: 288,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 40),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Form(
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
                        label: "Email",
                        controller: emailController,
                        validator: validController.validateEmail,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        label: "Password",
                        controller: passwordController,
                        isPassword: true,
                        validator: validController.validatePassword,
                      ),
                      const SizedBox(height: 24),

                      // Sign Up button
                      CustomButton(
                        text: "Sign up",
                        backgroundColor: const Color(0xFFEB9F4A),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            // Call signup function
                            authController
                                .signup(
                                  usernameController.text,
                                  emailController.text,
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
                                        content: Text("Sign up failed"),
                                      ),
                                    );
                                  }
                                });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Text button to go to login page
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Already have an account? ",
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context); // Back to login
                                  },
                                  child: const Text(
                                    "Login",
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
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset(
                "assets/intrologo.png",
                height: 300,
                width: 428,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
