import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class SignupPage extends StatelessWidget {
  SignupPage({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // ✅ pass context here
  Future<void> signup(BuildContext context) async {
    final dio = Dio();

    try {
      print("🚀 Calling Signup API...");

      final response = await dio.post(
        "https://curatorial-adenophyllous-kamari.ngrok-free.dev/auth/signup",
        data: {
          "name": nameController.text,
          "password": passwordController.text,
        },
      );

      print("✅ Signup Success: ${response.data}");

      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Success: ${response.data}")),
      );
    } catch (e) {
      print("❌ Signup Error: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () => signup(context), // ✅ pass context
              child: const Text("Signup"),
            ),
          ],
        ),
      ),
    );
  }
}