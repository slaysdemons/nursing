class Vaccine {
  final int? id;
  final String name;
  final String site;
  final String dose;
  final String temperature;
  final String schedule;

  Vaccine({
    this.id,
    required this.name,
    required this.site,
    required this.dose,
    required this.temperature,
    this.schedule = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'site': site,
      'dose': dose,
      'temperature': temperature,
      'schedule': schedule,
    };
  }

  factory Vaccine.fromMap(Map<String, dynamic> map) {
    return Vaccine(
      id: map['id'],
      name: map['name'],
      site: map['site'],
      dose: map['dose'],
      temperature: map['temperature'],
      schedule: map['schedule'] ?? '',
    );
  }
}
