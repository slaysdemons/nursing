import 'package:flutter/services.dart' show rootBundle;
import 'dart:typed_data';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfSearchService {
  /// Busca texto en una lista de archivos PDF (assets) sin renderizarlos.
  /// Retorna un mapa donde la clave es el índice del PDF y el valor es el número de coincidencias.
  Future<Map<int, int>> searchInAssets(
      List<String> assetPaths, String query) async {
    final Map<int, int> results = {};

    if (query.isEmpty) return results;

    for (int i = 0; i < assetPaths.length; i++) {
      try {
        // Cargar el archivo PDF desde assets
        final ByteData data = await rootBundle.load(assetPaths[i]);
        final List<int> bytes = data.buffer.asUint8List();

        // Crear documento PDF
        final PdfDocument document = PdfDocument(inputBytes: bytes);

        // Extraer texto y buscar coincidencias
        // Nota: Syncfusion PDF (core) no tiene un método directo "searchText" como el Viewer,
        // así que usamos extracción de texto para contar coincidencias.
        // Para una búsqueda más precisa, iteramos por páginas.
        int matchCount = 0;
        String lowerQuery = query.toLowerCase();

        for (int pageIndex = 0; pageIndex < document.pages.count; pageIndex++) {
          final String pageText =
              PdfTextExtractor(document).extractText(startPageIndex: pageIndex);

          // Conteo simple de ocurrencias en el texto de la página
          int index = 0;
          while (true) {
            index = pageText.toLowerCase().indexOf(lowerQuery, index);
            if (index == -1) break;
            matchCount++;
            index += lowerQuery.length;
          }
        }

        if (matchCount > 0) {
          results[i] = matchCount;
        }

        // Liberar recursos
        document.dispose();
      } catch (e) {
        print('Error buscando en PDF ${assetPaths[i]}: $e');
      }
    }

    return results;
  }
}
