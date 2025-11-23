class Insulin {
  final int? id;
  final String name;
  final String type; // rápida, intermedia, larga
  final String onset; // inicio de acción
  final String peak; // pico
  final String duration; // duración
  final String administration;

  Insulin({
    this.id,
    required this.name,
    required this.type,
    required this.onset,
    required this.peak,
    required this.duration,
    this.administration = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'onset': onset,
      'peak': peak,
      'duration': duration,
      'administration': administration,
    };
  }

  factory Insulin.fromMap(Map<String, dynamic> map) {
    return Insulin(
      id: map['id'],
      name: map['name'],
      type: map['type'],
      onset: map['onset'],
      peak: map['peak'],
      duration: map['duration'],
      administration: map['administration'] ?? '',
    );
  }
}
