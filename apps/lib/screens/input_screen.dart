import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/firebase_service.dart';
import '../services/sqlite_service.dart';
import '../services/notification_service.dart';
import 'result_screen.dart';
import 'history_screen.dart';
import 'login_screen.dart';
import '../services/auth_service.dart';



class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final controller = TextEditingController();
  bool loading = false;

  void analyze() async {
    if (controller.text.isEmpty) return;

    setState(() => loading = true);

    try {
      final result = await ApiService.predictMood(controller.text);

      // Firebase
      await FirebaseService.saveDiary(
        text: controller.text,
        mood: result.mood,
        confidence: result.confidence,
      );

      // SQLite
      await SQLiteService.insertDiary(
        text: controller.text,
        mood: result.mood,
        confidence: result.confidence,
      );

      // Notification
      await NotificationService.showNotification();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            text: controller.text,
            mood: result.mood,
            confidence: result.confidence,
          ),
        ),
      );
    } catch (e) {
      print("ANALYZE ERROR: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error")),
      );
    }

    setState(() => loading = false);
  }

  void logout() async {
    await AuthService.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mood Diary"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: const Icon(Icons.history),
          ),
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: "Tulis diary kamu...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : analyze,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Analyze"),
            ),
          ],
        ),
      ),
    );
  }
}