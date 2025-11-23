class ScaleResult {
  final int? id;
  final String scaleType; // glasgow, rass, etc.
  final int score;
  final String interpretation;
  final String details; // JSON con detalles de respuestas
  final DateTime timestamp;

  ScaleResult({
    this.id,
    required this.scaleType,
    required this.score,
    required this.interpretation,
    this.details = '',
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'scale_type': scaleType,
      'score': score,
      'interpretation': interpretation,
      'details': details,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ScaleResult.fromMap(Map<String, dynamic> map) {
    return ScaleResult(
      id: map['id'],
      scaleType: map['scale_type'],
      score: map['score'],
      interpretation: map['interpretation'],
      details: map['details'] ?? '',
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}
