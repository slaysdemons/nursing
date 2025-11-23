class NandaDiagnosis {
  final String code;
  final String label;
  final String definition;
  final List<String> definingCharacteristics;
  final List<String> relatedFactors;
  final List<String> riskPopulation;
  final List<String> associatedConditions;

  NandaDiagnosis({
    required this.code,
    required this.label,
    required this.definition,
    required this.definingCharacteristics,
    required this.relatedFactors,
    required this.riskPopulation,
    required this.associatedConditions,
  });

  factory NandaDiagnosis.fromJson(Map<String, dynamic> json) {
    return NandaDiagnosis(
      code: json['code'] ?? '',
      label: json['label'] ?? '',
      definition: json['definition'] ?? '',
      definingCharacteristics: List<String>.from(json['defining_characteristics'] ?? []),
      relatedFactors: List<String>.from(json['related_factors'] ?? []),
      riskPopulation: List<String>.from(json['risk_population'] ?? []),
      associatedConditions: List<String>.from(json['associated_conditions'] ?? []),
    );
  }
}
