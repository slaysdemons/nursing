import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'dart:io';
import '../../theme/app_theme.dart';

class PdfViewerScreen extends StatefulWidget {
  final String title;
  final String? assetPath;
  final String? filePath;

  const PdfViewerScreen({
    Key? key,
    required this.title,
    this.assetPath,
    this.filePath,
  })  : assert(assetPath != null || filePath != null,
            'Either assetPath or filePath must be provided'),
        super(key: key);

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  final PdfViewerController _pdfController = PdfViewerController();
  final TextEditingController _searchCtrl = TextEditingController();
  int _currentPage = 1;
  int _totalPages = 0;
  PdfTextSearchResult? _searchResult;

  void _search(String query) {
    if (query.isNotEmpty) {
      _searchResult = _pdfController.searchText(query);
      if (_searchResult != null) {
        _searchResult!.addListener(() {
          if (mounted) {
            setState(() {});
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _pdfController.dispose();
    _searchCtrl.dispose();
    _searchResult?.removeListener(() {});
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppTheme.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _showSearchDialog,
            tooltip: 'Buscar en PDF',
          ),
          if (_totalPages > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Text(
                '$_currentPage/$_totalPages',
                style: const TextStyle(fontSize: 14),
              ),
            ),
        ],
      ),
      body: kIsWeb ? _buildWebFallback() : _buildPdfViewer(),
    );
  }

  Widget _buildWebFallback() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 80,
                  color: AppTheme.primaryColor,
                ),
                const SizedBox(height: 24),
                Text(
                  'Visualización de PDF en Web',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                const Text(
                  'La visualización de PDFs tiene soporte limitado en navegadores web.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                const Text(
                  '📱 Para ver los PDFs, usa la versión móvil de la app',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPdfViewer() {
    // Si hay filePath (archivo local), usarlo; sino usar assetPath
    if (widget.filePath != null) {
      return SfPdfViewer.file(
        File(widget.filePath!),
        controller: _pdfController,
        // OPTIMIZACIONES DE RENDIMIENTO - Modo continuo fluido
        pageLayoutMode: PdfPageLayoutMode.continuous,
        scrollDirection: PdfScrollDirection.vertical,
        enableDoubleTapZooming: true,
        enableTextSelection: false, // Deshabilitado para mejor rendimiento
        canShowScrollHead: false,
        canShowScrollStatus: false,
        canShowPaginationDialog: false,
        pageSpacing: 4, // Pequeño espacio para distinguir páginas
        enableHyperlinkNavigation:
            false, // Deshabilitado para mejor rendimiento
        initialZoomLevel: 1.0,
        onDocumentLoaded: (details) {
          if (mounted) {
            setState(() {
              _totalPages = details.document.pages.count;
              _currentPage = 1;
            });
          }
        },
        onDocumentLoadFailed: (details) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${details.description}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        onPageChanged: (details) {
          if (mounted) {
            setState(() => _currentPage = details.newPageNumber);
          }
        },
      );
    }

    return SfPdfViewer.asset(
      widget.assetPath!,
      controller: _pdfController,
      // OPTIMIZACIONES DE RENDIMIENTO - Modo continuo fluido
      pageLayoutMode: PdfPageLayoutMode.continuous,
      scrollDirection: PdfScrollDirection.vertical,
      enableDoubleTapZooming: true,
      enableTextSelection: false, // Deshabilitado para mejor rendimiento
      canShowScrollHead: false,
      canShowScrollStatus: false,
      canShowPaginationDialog: false,
      pageSpacing: 4, // Pequeño espacio para distinguir páginas
      enableHyperlinkNavigation: false, // Deshabilitado para mejor rendimiento
      initialZoomLevel: 1.0,
      onDocumentLoaded: (details) {
        if (mounted) {
          setState(() {
            _totalPages = details.document.pages.count;
            _currentPage = 1;
          });
        }
      },
      onDocumentLoadFailed: (details) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${details.description}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      onPageChanged: (details) {
        if (mounted) {
          setState(() => _currentPage = details.newPageNumber);
        }
      },
    );
  }

  void _showSearchDialog() {
    _searchCtrl.clear();
    _pdfController.clearSelection();
    _searchResult = null;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Buscar en el PDF'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _searchCtrl,
                decoration: const InputDecoration(
                  hintText: 'Escribe la palabra o frase',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                autofocus: true,
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    _search(value);
                    setDialogState(() {});
                  }
                },
              ),
              if (_searchResult != null && _searchResult!.hasResult)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () {
                          _searchResult!.previousInstance();
                          setDialogState(() {});
                        },
                        tooltip: 'Anterior',
                      ),
                      Text(
                        '${_searchResult!.currentInstanceIndex + 1} / ${_searchResult!.totalInstanceCount}',
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward),
                        onPressed: () {
                          _searchResult!.nextInstance();
                          setDialogState(() {});
                        },
                        tooltip: 'Siguiente',
                      ),
                    ],
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                _pdfController.clearSelection();
                _searchCtrl.clear();
                _searchResult = null;
                Navigator.of(ctx).pop();
              },
              child: const Text('Cerrar'),
            ),
            ElevatedButton(
              onPressed: () {
                final query = _searchCtrl.text.trim();
                if (query.isNotEmpty) {
                  _search(query);
                  setDialogState(() {});
                }
              },
              child: const Text('Buscar'),
            ),
          ],
        ),
      ),
    );
  }
}
