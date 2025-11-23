class CalculationHistory {
  final int? id;
  final String type; // dose, drip, delivery_date, etc.
  final String input; // JSON con los valores de entrada
  final String result; // Resultado del cálculo
  final DateTime timestamp;

  CalculationHistory({
    this.id,
    required this.type,
    required this.input,
    required this.result,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'input': input,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory CalculationHistory.fromMap(Map<String, dynamic> map) {
    return CalculationHistory(
      id: map['id'],
      type: map['type'],
      input: map['input'],
      result: map['result'],
      timestamp: DateTime.parse(map['timestamp']),
    );
  }
}
