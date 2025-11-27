import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passController = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FlutterLogo(size: 70),
            const SizedBox(height: 15),
            const Text("Sign up", style: TextStyle(fontSize: 26)),
            const SizedBox(height: 30),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Name:")),
            TextField(controller: nameController),
            const SizedBox(height: 20),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Email:")),
            TextField(controller: emailController),
            const SizedBox(height: 20),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Password:")),
            TextField(controller: passController, obscureText: true),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () => showMessage(context),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(45)),
              child: const Text("Sign Up"),
            ),
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Back"))
          ],
        ),
      ),
    );
  }
}
