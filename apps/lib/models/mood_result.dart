class MoodResult {
  final String mood;
  final double confidence;

  MoodResult({
    required this.mood,
    required this.confidence,
  });

  factory MoodResult.fromJson(Map<String, dynamic> json) {
    return MoodResult(
      mood: json['mood'] ?? 'unknown',
      confidence: (json['confidence'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "mood": mood,
      "confidence": confidence,
    };
  }
}