import 'dart:io';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pdf_metadata.dart';
import '../config/pdf_config.dart';

class PdfCacheService {
  static const String _metadataKey = 'pdf_metadata';
  static const String _cacheDir = 'pdfs';

  /// Copia un PDF desde assets al almacenamiento local
  Future<String?> cachePdfFromAsset(
    String id,
    String assetPath, {
    Function(double)? onProgress,
  }) async {
    try {
      // Obtener directorio de caché
      final directory = await _getCacheDirectory();
      final filePath = '${directory.path}/$id.pdf';

      // Verificar si ya existe
      final file = File(filePath);
      if (await file.exists()) {
        return filePath;
      }

      // Leer asset
      onProgress?.call(0.3);
      final byteData = await rootBundle.load(assetPath);

      onProgress?.call(0.6);

      // Escribir a archivo local
      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
        flush: true, // Asegurar escritura en disco
      );

      onProgress?.call(0.9);

      // Actualizar metadata
      await _updateMetadata(id, filePath, byteData.lengthInBytes);

      onProgress?.call(1.0);

      return filePath;
    } catch (e) {
      print('Error caching PDF: $e');
      return null;
    }
  }

  /// Obtiene la ruta del PDF si está en caché
  Future<String?> getCachedPdfPath(String id) async {
    try {
      final directory = await _getCacheDirectory();
      final filePath = '${directory.path}/$id.pdf';
      final file = File(filePath);

      if (await file.exists()) {
        // OPTIMIZACIÓN: Verificar integridad del archivo
        // Si el archivo está vacío o es muy pequeño (menor a 1KB), considerarlo inválido
        if (await file.length() < 1024) {
          print('Cached file corrupted or too small, deleting: $id');
          await deletePdf(id);
          return null;
        }
        return filePath;
      }
      return null;
    } catch (e) {
      print('Error getting cached PDF: $e');
      return null;
    }
  }

  /// Verifica si un PDF está en caché
  Future<bool> isPdfCached(String id) async {
    final path = await getCachedPdfPath(id);
    return path != null;
  }

  /// Elimina un PDF del caché
  Future<bool> deletePdf(String id) async {
    try {
      final directory = await _getCacheDirectory();
      final filePath = '${directory.path}/$id.pdf';
      final file = File(filePath);

      if (await file.exists()) {
        await file.delete();
        await _removeMetadata(id);
        return true;
      }
      return false;
    } catch (e) {
      print('Error deleting PDF: $e');
      return false;
    }
  }

  /// Obtiene el tamaño de un archivo en caché
  Future<int?> getFileSize(String id) async {
    try {
      final path = await getCachedPdfPath(id);
      if (path != null) {
        final file = File(path);
        return await file.length();
      }
      return null;
    } catch (e) {
      print('Error getting file size: $e');
      return null;
    }
  }

  /// Obtiene el tamaño total del caché
  Future<int> getTotalCacheSize() async {
    try {
      final directory = await _getCacheDirectory();
      int totalSize = 0;

      await for (var entity in directory.list()) {
        if (entity is File && entity.path.endsWith('.pdf')) {
          totalSize += await entity.length();
        }
      }

      return totalSize;
    } catch (e) {
      print('Error getting cache size: $e');
      return 0;
    }
  }

  /// Limpia todo el caché
  Future<bool> clearCache() async {
    try {
      final directory = await _getCacheDirectory();

      await for (var entity in directory.list()) {
        if (entity is File && entity.path.endsWith('.pdf')) {
          await entity.delete();
        }
      }

      // Limpiar metadata
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_metadataKey);

      return true;
    } catch (e) {
      print('Error clearing cache: $e');
      return false;
    }
  }

  /// Obtiene metadata de todos los PDFs
  Future<List<PdfMetadata>> getAllMetadata() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final metadataJson = prefs.getString(_metadataKey);

      if (metadataJson != null) {
        final List<dynamic> decoded = json.decode(metadataJson);
        return decoded.map((item) => PdfMetadata.fromJson(item)).toList();
      }

      // Si no hay metadata, crear desde configuración
      return PdfConfig.books.map((book) {
        return PdfMetadata(
          id: book['id'],
          title: book['title'],
          assetPath: book['assetPath'],
          estimatedSize: book['estimatedSize'],
        );
      }).toList();
    } catch (e) {
      print('Error getting metadata: $e');
      return [];
    }
  }

  /// Obtiene metadata de un PDF específico
  Future<PdfMetadata?> getMetadata(String id) async {
    final allMetadata = await getAllMetadata();
    try {
      return allMetadata.firstWhere((m) => m.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Directorio de caché
  Future<Directory> _getCacheDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final cacheDir = Directory('${appDir.path}/$_cacheDir');

    if (!await cacheDir.exists()) {
      await cacheDir.create(recursive: true);
    }

    return cacheDir;
  }

  /// Actualiza metadata de un PDF
  Future<void> _updateMetadata(String id, String path, int size) async {
    try {
      final allMetadata = await getAllMetadata();
      final index = allMetadata.indexWhere((m) => m.id == id);

      if (index != -1) {
        allMetadata[index] = allMetadata[index].copyWith(
          isDownloaded: true,
          downloadDate: DateTime.now(),
          actualSize: size,
        );
      } else {
        final bookConfig = PdfConfig.getBookById(id);
        if (bookConfig != null) {
          allMetadata.add(PdfMetadata(
            id: id,
            title: bookConfig['title'],
            assetPath: bookConfig['assetPath'],
            estimatedSize: bookConfig['estimatedSize'],
            isDownloaded: true,
            downloadDate: DateTime.now(),
            actualSize: size,
          ));
        }
      }

      await _saveAllMetadata(allMetadata);
    } catch (e) {
      print('Error updating metadata: $e');
    }
  }

  /// Elimina metadata de un PDF
  Future<void> _removeMetadata(String id) async {
    try {
      final allMetadata = await getAllMetadata();
      final index = allMetadata.indexWhere((m) => m.id == id);

      if (index != -1) {
        allMetadata[index] = allMetadata[index].copyWith(
          isDownloaded: false,
          downloadDate: null,
          actualSize: null,
        );
        await _saveAllMetadata(allMetadata);
      }
    } catch (e) {
      print('Error removing metadata: $e');
    }
  }

  /// Guarda toda la metadata
  Future<void> _saveAllMetadata(List<PdfMetadata> metadata) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = json.encode(metadata.map((m) => m.toJson()).toList());
      await prefs.setString(_metadataKey, encoded);
    } catch (e) {
      print('Error saving metadata: $e');
    }
  }
}
