import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  static final _db = FirebaseFirestore.instance;

  // CREATE
  static Future<void> saveDiary({
    required String text,
    required String mood,
    required double confidence,
  }) async {
    await _db.collection("diaries").add({
      "text": text,
      "mood": mood,
      "confidence": confidence,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  // READ (Realtime)
  static Stream<QuerySnapshot> getDiaries() {
    return _db
        .collection("diaries")
        .orderBy("timestamp", descending: true)
        .snapshots();
  }

  // UPDATE
  static Future<void> updateDiary({
    required String docId,
    required String newText,
  }) async {
    await _db.collection("diaries").doc(docId).update({
      "text": newText,
    });
  }

  // DELETE
  static Future<void> deleteDiary(String docId) async {
    await _db.collection("diaries").doc(docId).delete();
  }
}