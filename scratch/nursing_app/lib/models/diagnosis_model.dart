class Diagnosis {
  final int? id;
  final String code;
  final String label;
  final String definition;
  final String definingCharacteristics;
  final String relatedFactors;
  final String riskPopulation;
  final String associatedConditions;

  Diagnosis({
    this.id,
    required this.code,
    required this.label,
    required this.definition,
    this.definingCharacteristics = '',
    this.relatedFactors = '',
    this.riskPopulation = '',
    this.associatedConditions = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'code': code,
      'label': label,
      'definition': definition,
      'defining_characteristics': definingCharacteristics,
      'related_factors': relatedFactors,
      'risk_population': riskPopulation,
      'associated_conditions': associatedConditions,
    };
  }

  factory Diagnosis.fromMap(Map<String, dynamic> map) {
    return Diagnosis(
      id: map['id'],
      code: map['code'],
      label: map['label'],
      definition: map['definition'],
      definingCharacteristics: map['defining_characteristics'] ?? '',
      relatedFactors: map['related_factors'] ?? '',
      riskPopulation: map['risk_population'] ?? '',
      associatedConditions: map['associated_conditions'] ?? '',
    );
  }
}
