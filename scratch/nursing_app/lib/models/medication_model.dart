class Medication {
  final int? id;
  final String type;
  final String name;
  final String description;
  final String dilution;
  final String administration;
  final String indications;
  final String contraindications;
  final String adverseReactions;

  Medication({
    this.id,
    required this.type,
    required this.name,
    required this.description,
    this.dilution = '',
    this.administration = '',
    this.indications = '',
    this.contraindications = '',
    this.adverseReactions = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'description': description,
      'dilution': dilution,
      'administration': administration,
      'indications': indications,
      'contraindications': contraindications,
      'adverse_reactions': adverseReactions,
    };
  }

  factory Medication.fromMap(Map<String, dynamic> map) {
    return Medication(
      id: map['id'],
      type: map['type'],
      name: map['name'],
      description: map['description'],
      dilution: map['dilution'] ?? '',
      administration: map['administration'] ?? '',
      indications: map['indications'] ?? '',
      contraindications: map['contraindications'] ?? '',
      adverseReactions: map['adverse_reactions'] ?? '',
    );
  }
}
