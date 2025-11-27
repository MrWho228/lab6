import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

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

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const FlutterLogo(size: 70),
            const SizedBox(height: 15),
            const Text("Reset Password", style: TextStyle(fontSize: 26)),
            const SizedBox(height: 30),
            const Align(
                alignment: Alignment.centerLeft, child: Text("Email:")),
            TextField(controller: emailController),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () => showMessage(context),
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(45)),
              child: const Text("Reset"),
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
