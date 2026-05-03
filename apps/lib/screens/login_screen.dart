import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'input_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passController = TextEditingController();

  bool loading = false;
  String error = "";

  void login() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      await AuthService.login(
        emailController.text.trim(),
        passController.text.trim(),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const InputScreen()),
      );
    } on Exception catch (e) {
      setState(() {
        error = e.toString();
      });
    }

    setState(() => loading = false);
  }

  void register() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      await AuthService.register(
        emailController.text.trim(),
        passController.text.trim(),
      );

      setState(() {
        error = "Register berhasil, silakan login";
      });
    } on Exception catch (e) {
      setState(() {
        error = e.toString();
      });
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),

            const SizedBox(height: 10),

            if (error.isNotEmpty)
              Text(
                error,
                style: const TextStyle(color: Colors.red),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : login,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Login"),
            ),

            TextButton(
              onPressed: loading ? null : register,
              child: const Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}