class NocResult {
  final String code;
  final String name;
  final String definition;
  final List<String> indicators;
  final String scale;

  NocResult({
    required this.code,
    required this.name,
    required this.definition,
    required this.indicators,
    required this.scale,
  });

  factory NocResult.fromJson(Map<String, dynamic> json) {
    return NocResult(
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      definition: json['definition'] ?? '',
      indicators: List<String>.from(json['indicators'] ?? []),
      scale: json['scale'] ?? '',
    );
  }
}
