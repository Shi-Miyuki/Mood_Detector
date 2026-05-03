import 'package:flutter/material.dart';

class DiaryCard extends StatelessWidget {
  final String mood;
  final String text;
  final double confidence;
  final VoidCallback? onDelete;

  const DiaryCard({
    super.key,
    required this.mood,
    required this.text,
    required this.confidence,
    this.onDelete,
  });

  Color getMoodColor() {
    switch (mood.toLowerCase()) {
      case 'happy':
        return Colors.green;
      case 'sadness':
        return Colors.blue;
      case 'anger':
        return Colors.red;
      case 'fear':
        return Colors.orange;
      case 'love':
        return Colors.pink;
      default:
        return Colors.grey;
    }
  }

  IconData getMoodIcon() {
    switch (mood.toLowerCase()) {
      case 'happy':
        return Icons.sentiment_satisfied;
      case 'sadness':
        return Icons.sentiment_dissatisfied;
      case 'anger':
        return Icons.sentiment_very_dissatisfied;
      case 'fear':
        return Icons.warning;
      case 'love':
        return Icons.favorite;
      default:
        return Icons.sentiment_neutral;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getMoodColor();

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Icon(getMoodIcon(), color: color),
        title: Text(
          mood.toUpperCase(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        subtitle: Text(text),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("${(confidence * 100).toStringAsFixed(0)}%"),
            if (onDelete != null)
              IconButton(
                icon: const Icon(Icons.delete, size: 18),
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}