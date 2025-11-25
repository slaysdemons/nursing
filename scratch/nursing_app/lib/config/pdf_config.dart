class PdfConfig {
  static const List<Map<String, dynamic>> books = [
    {
      'id': 'nanda',
      'title': 'NANDA',
      'subtitle': 'Diagnósticos de Enfermería',
      'edition': '2024-2026',
      'assetPath': 'assets/pdfs/sample.pdf',
      'estimatedSize': 5242880, // 5 MB estimado
      'color': 0xFF2196F3, // AppTheme.primaryColor
    },
    {
      'id': 'noc',
      'title': 'NOC',
      'subtitle': 'Clasificación de Resultados de Enfermería',
      'edition': 'Séptima Edición',
      'assetPath': 'assets/pdfs/NOC.pdf',
      'estimatedSize': 6703028, // 6.7 MB
      'color': 0xFF4CAF50, // AppTheme.successColor
    },
    {
      'id': 'nic',
      'title': 'NIC',
      'subtitle': 'Clasificación de Intervenciones de Enfermería',
      'edition': 'Octava Edición',
      'assetPath': 'assets/pdfs/NIC.pdf',
      'estimatedSize': 27670067, // 27 MB
      'color': 0xFFFF9800, // AppTheme.accentColor
    },
  ];

  static Map<String, dynamic>? getBookById(String id) {
    try {
      return books.firstWhere((book) => book['id'] == id);
    } catch (e) {
      return null;
    }
  }
}
