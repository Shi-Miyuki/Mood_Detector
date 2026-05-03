class DiaryEntry {
  final int? id; // SQLite primary key
  final String text;
  final String mood;
  final double confidence;
  final String date;

  DiaryEntry({
    this.id,
    required this.text,
    required this.mood,
    required this.confidence,
    required this.date,
  });

  // =========================
  // SQLITE (Map)
  // =========================
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "text": text,
      "mood": mood,
      "confidence": confidence,
      "date": date,
    };
  }

  factory DiaryEntry.fromMap(Map<String, dynamic> map) {
    return DiaryEntry(
      id: map['id'],
      text: map['text'] ?? '',
      mood: map['mood'] ?? '',
      confidence: (map['confidence'] ?? 0).toDouble(),
      date: map['date'] ?? '',
    );
  }

  // =========================
  // FIREBASE (optional)
  // =========================
  factory DiaryEntry.fromFirestore(
      String id, Map<String, dynamic> json) {
    return DiaryEntry(
      id: null, // Firestore pakai string id, kita tidak pakai di sini
      text: json['text'] ?? '',
      mood: json['mood'] ?? '',
      confidence: (json['confidence'] ?? 0).toDouble(),
      date: json['timestamp'] != null
          ? json['timestamp'].toDate().toString()
          : '',
    );
  }
}