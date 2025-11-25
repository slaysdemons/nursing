import 'package:flutter/material.dart';
import 'pdf_viewer_screen.dart';
import 'multi_pdf_viewer_screen.dart';
import '../../services/pdf_cache_service.dart';
import '../../models/pdf_metadata.dart';
import '../../config/pdf_config.dart';
import 'package:open_filex/open_filex.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final _cacheService = PdfCacheService();
  List<PdfMetadata> _metadata = [];
  bool _isLoading = true;
  Map<String, double> _downloadProgress = {};

  @override
  void initState() {
    super.initState();
    _loadMetadata();
  }

  Future<void> _loadMetadata() async {
    setState(() => _isLoading = true);
    final metadata = await _cacheService.getAllMetadata();
    setState(() {
      _metadata = metadata;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Libros'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showCacheInfo,
            tooltip: 'Información de caché',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadMetadata,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: PdfConfig.books.length,
                itemBuilder: (context, index) {
                  final book = PdfConfig.books[index];
                  final metadata = _metadata.firstWhere(
                    (m) => m.id == book['id'],
                    orElse: () => PdfMetadata(
                      id: book['id'],
                      title: book['title'],
                      assetPath: book['assetPath'],
                      estimatedSize: book['estimatedSize'],
                    ),
                  );

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _buildBookCard(book, metadata),
                  );
                },
              ),
            ),
    );
  }

  Widget _buildBookCard(Map<String, dynamic> book, PdfMetadata metadata) {
    final isDownloading = _downloadProgress.containsKey(book['id']);
    final progress = _downloadProgress[book['id']] ?? 0.0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          InkWell(
            onTap: null,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book['title'],
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(book['color']),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              book['subtitle'],
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              book['edition'],
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildStatusIcon(metadata, isDownloading),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildStatusInfo(metadata, isDownloading, progress),
                ],
              ),
            ),
          ),
          if (!isDownloading)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (metadata.isDownloaded) ...[
                    TextButton.icon(
                      onPressed: () => _deletePdf(book['id']),
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text('Eliminar'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.red.shade700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      onPressed: () => _openExternalPdf(book['id']),
                      icon: const Icon(Icons.open_in_new, size: 18),
                      label: const Text('Abrir'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(book['color']),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ] else ...[
                    ElevatedButton.icon(
                      onPressed: () => _cachePdf(book),
                      icon: const Icon(Icons.download, size: 18),
                      label: const Text('Descargar'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(book['color']),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          if (isDownloading)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius:
                    const BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(book['color']),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Descargando... ${(progress * 100).toStringAsFixed(0)}%',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blue.shade900,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatusIcon(PdfMetadata metadata, bool isDownloading) {
    if (isDownloading) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.blue.shade100,
          shape: BoxShape.circle,
        ),
        child: const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    if (metadata.isDownloaded) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.shade100,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.check_circle,
          color: Colors.green.shade700,
          size: 24,
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.cloud_download,
        color: Colors.grey.shade600,
        size: 24,
      ),
    );
  }

  Widget _buildStatusInfo(
      PdfMetadata metadata, bool isDownloading, double progress) {
    if (isDownloading) {
      final downloaded = (metadata.estimatedSize * progress).toInt();
      final downloadedMB = (downloaded / (1024 * 1024)).toStringAsFixed(1);
      final totalMB =
          (metadata.estimatedSize / (1024 * 1024)).toStringAsFixed(1);

      return Row(
        children: [
          Icon(Icons.downloading, size: 16, color: Colors.blue.shade700),
          const SizedBox(width: 6),
          Text(
            'Descargando: $downloadedMB MB / $totalMB MB',
            style: TextStyle(
              fontSize: 13,
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      );
    }

    if (metadata.isDownloaded) {
      return Row(
        children: [
          Icon(Icons.check_circle, size: 16, color: Colors.green.shade700),
          const SizedBox(width: 6),
          Text(
            'Descargado (${metadata.sizeFormatted})',
            style: TextStyle(
              fontSize: 13,
              color: Colors.green.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (metadata.downloadDate != null) ...[
            const SizedBox(width: 8),
            Text(
              '• ${_formatDate(metadata.downloadDate!)}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ],
      );
    }

    return Row(
      children: [
        Icon(Icons.cloud_outlined, size: 16, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Text(
          'No descargado (${metadata.sizeFormatted})',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) {
      return 'Hoy';
    } else if (diff.inDays == 1) {
      return 'Ayer';
    } else if (diff.inDays < 7) {
      return 'Hace ${diff.inDays} días';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  Future<void> _cachePdf(Map<String, dynamic> book) async {
    setState(() {
      _downloadProgress[book['id']] = 0.0;
    });

    try {
      final path = await _cacheService.cachePdfFromAsset(
        book['id'],
        book['assetPath'],
        onProgress: (progress) {
          setState(() {
            _downloadProgress[book['id']] = progress;
          });
        },
      );

      setState(() {
        _downloadProgress.remove(book['id']);
      });

      if (path != null) {
        await _loadMetadata();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${book['title']} descargado correctamente'),
              backgroundColor: Colors.green,
              action: SnackBarAction(
                label: 'Ver',
                textColor: Colors.white,
                onPressed: () {
                  final metadata =
                      _metadata.firstWhere((m) => m.id == book['id']);
                  _openPdf(book, metadata);
                },
              ),
            ),
          );
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error al descargar el PDF'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _downloadProgress.remove(book['id']);
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deletePdf(String id) async {
    final book = PdfConfig.getBookById(id);
    if (book == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar PDF'),
        content: Text(
          '¿Deseas eliminar ${book['title']} del almacenamiento local?\n\nPodrás descargarlo nuevamente cuando lo necesites.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await _cacheService.deletePdf(id);
      if (success) {
        await _loadMetadata();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${book['title']} eliminado'),
              backgroundColor: Colors.orange,
            ),
          );
        }
      }
    }
  }

  void _openPdf(Map<String, dynamic> book, PdfMetadata metadata) async {
    // Obtener ruta del PDF (caché o asset)
    String? pdfPath = await _cacheService.getCachedPdfPath(book['id']);
    final useCache = pdfPath != null;

    if (book['isMultiPart'] == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MultiPdfViewerScreen(
            title: '${book['title']} - ${book['subtitle']}',
            assetPaths: List<String>.from(book['parts']),
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewerScreen(
            title: book['title'],
            assetPath: useCache ? null : book['assetPath'],
            filePath: useCache ? pdfPath : null,
          ),
        ),
      );
    }
  }

  Future<void> _openExternalPdf(String id) async {
    final path = await _cacheService.getCachedPdfPath(id);
    if (path != null) {
      final result = await OpenFilex.open(path);
      if (result.type != ResultType.done) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('No se pudo abrir el archivo: ${result.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('El archivo no está descargado'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  Future<void> _showCacheInfo() async {
    final totalSize = await _cacheService.getTotalCacheSize();
    final totalSizeMB = (totalSize / (1024 * 1024)).toStringAsFixed(1);
    final downloadedCount = _metadata.where((m) => m.isDownloaded).length;

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Información de Caché'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('PDFs descargados',
                '$downloadedCount de ${PdfConfig.books.length}'),
            const SizedBox(height: 8),
            _buildInfoRow('Espacio usado', '$totalSizeMB MB'),
            const Divider(height: 24),
            Text(
              'Los PDFs descargados se almacenan localmente para acceso rápido y funcionamiento offline.',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
        actions: [
          if (downloadedCount > 0)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _confirmClearCache();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Limpiar caché'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Future<void> _confirmClearCache() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar Caché'),
        content: const Text(
          '¿Deseas eliminar todos los PDFs descargados?\n\nEsto liberará espacio en tu dispositivo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Limpiar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final success = await _cacheService.clearCache();
      if (success) {
        await _loadMetadata();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Caché limpiado correctamente'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    }
  }
}
