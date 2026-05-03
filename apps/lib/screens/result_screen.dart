import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final String text;
  final String mood;
  final double confidence;

  const ResultScreen({
    super.key,
    required this.text,
    required this.mood,
    required this.confidence,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Result")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Diary: $text"),
            const SizedBox(height: 20),
            Text("Mood: $mood"),
            Text("Confidence: ${(confidence * 100).toStringAsFixed(0)}%"),
          ],
        ),
      ),
    );
  }
}