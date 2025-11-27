import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'reset_password.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  void showMessage(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Message"),
          content: const Text("Need to implement"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: const [
                FlutterLogo(size: 70),
                SizedBox(height: 10),
                Text(
                  "Flutter",
                  style: TextStyle(fontSize: 32),
                )
              ],
            ),
            const SizedBox(height: 40),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Email:")),
            TextField(controller: emailController),
            const SizedBox(height: 20),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Password:")),
            TextField(controller: passwordController, obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => showMessage(context),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(45)),
              child: const Text("Login"),
            ),
            TextButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SignUpScreen())),
                child: const Text("Sign up")),
            TextButton(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ResetPasswordScreen())),
                child: const Text("Reset password")),
          ],
        ),
      ),
    );
  }
}
