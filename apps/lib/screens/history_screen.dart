import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseService.getDiaries(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return const Center(child: Text("No data"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final data = docs[i];

              return ListTile(
                title: Text(data['mood']),
                subtitle: Text(data['text']),
                trailing: Text(
                  "${(data['confidence'] * 100).toStringAsFixed(0)}%",
                ),
                onLongPress: () {
                  FirebaseService.deleteDiary(data.id);
                },
              );
            },
          );
        },
      ),
    );
  }
}