class NicIntervention {
  final String code;
  final String name;
  final String definition;
  final List<String> activities;

  NicIntervention({
    required this.code,
    required this.name,
    required this.definition,
    required this.activities,
  });

  factory NicIntervention.fromJson(Map<String, dynamic> json) {
    return NicIntervention(
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      definition: json['definition'] ?? '',
      activities: List<String>.from(json['activities'] ?? []),
    );
  }
}
