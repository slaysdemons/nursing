import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../theme/app_theme.dart';
import '../../services/pdf_search_service.dart';

class MultiPdfViewerScreen extends StatefulWidget {
  final String title;
  final List<String> assetPaths;

  const MultiPdfViewerScreen({
    Key? key,
    required this.title,
    required this.assetPaths,
  }) : super(key: key);

  @override
  State<MultiPdfViewerScreen> createState() => _MultiPdfViewerScreenState();
}

class _MultiPdfViewerScreenState extends State<MultiPdfViewerScreen> {
  late PageController _pageController;
  final Map<int, PdfViewerController> _pdfControllers = {};
  final TextEditingController _searchCtrl = TextEditingController();
  int _currentPart = 0;
  int _currentPage = 1;
  int _totalPages = 0;

  // Resultados de búsqueda por parte
  final Map<int, PdfTextSearchResult> _searchResults = {};
  final List<SearchMatch> _allMatches = [];
  int _currentMatchIndex = -1;
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    // Crear controladores para todas las partes
    for (int i = 0; i < widget.assetPaths.length; i++) {
      _pdfControllers[i] = PdfViewerController();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _pdfControllers.values) {
      controller.dispose();
    }
    _searchCtrl.dispose();
    for (var result in _searchResults.values) {
      result.removeListener(() {});
    }
    super.dispose();
  }

  Future<void> _searchInAllParts(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
      _allMatches.clear();
      _currentMatchIndex = -1;
    });

    // Limpiar búsquedas visuales anteriores
    for (var result in _searchResults.values) {
      result.removeListener(() {});
    }
    _searchResults.clear();

    try {
      // 1. Búsqueda global en segundo plano (Headless)
      final searchService = PdfSearchService();
      final globalResults =
          await searchService.searchInAssets(widget.assetPaths, query);

      // 2. Procesar resultados globales
      globalResults.forEach((partIndex, count) {
        for (int i = 0; i < count; i++) {
          _allMatches.add(SearchMatch(
            partIndex: partIndex,
            matchIndex: i,
            partName: 'Parte ${partIndex + 1}',
          ));
        }
      });

      // 3. Si hay resultados en la parte actual, activar búsqueda visual inmediatamente
      if (globalResults.containsKey(_currentPart)) {
        final controller = _pdfControllers[_currentPart];
        if (controller != null) {
          final result = controller.searchText(query);
          _searchResults[_currentPart] = result;
        }
      }
    } catch (e) {
      print('Error en búsqueda global: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error en búsqueda: $e')),
        );
      }
    }

    if (mounted) {
      setState(() {
        _isSearching = false;
        if (_allMatches.isNotEmpty) {
          _currentMatchIndex = 0;
          // No navegamos automáticamente para no marear al usuario
        }
      });
    }
  }

  void _navigateToMatch(int matchIndex) {
    if (matchIndex < 0 || matchIndex >= _allMatches.length) return;

    final match = _allMatches[matchIndex];
    final query = _searchCtrl.text;

    // 1. Cambiar a la parte correcta si es necesario
    if (_currentPart != match.partIndex) {
      _pageController.jumpToPage(match.partIndex);
      // Al cambiar de página, necesitamos activar la búsqueda visual en esa página
      // si aún no se ha hecho
      if (!_searchResults.containsKey(match.partIndex)) {
        final controller = _pdfControllers[match.partIndex];
        if (controller != null) {
          final result = controller.searchText(query);
          _searchResults[match.partIndex] = result;
        }
      }
    }

    // 2. Navegar al resultado específico dentro de la parte
    // Nota: La navegación precisa al índice exacto es compleja porque
    // la búsqueda headless y la visual pueden diferir ligeramente en índices.
    // Lo mejor es navegar secuencialmente en la búsqueda visual.

    final result = _searchResults[match.partIndex];
    if (result != null) {
      // Intentamos sincronizar la navegación visual
      // Si es el primer resultado de esta parte, reseteamos
      if (match.matchIndex == 0) {
        // A veces clearSelection ayuda a resetear
        // result.nextInstance();
      }

      // Simplemente avanzamos al siguiente resultado visual
      result.nextInstance();
    }

    setState(() {
      _currentMatchIndex = matchIndex;
    });
  }

  void _nextMatch() {
    if (_allMatches.isEmpty) return;
    final nextIndex = (_currentMatchIndex + 1) % _allMatches.length;
    _navigateToMatch(nextIndex);
  }

  void _previousMatch() {
    if (_allMatches.isEmpty) return;
    final prevIndex =
        (_currentMatchIndex - 1 + _allMatches.length) % _allMatches.length;
    _navigateToMatch(prevIndex);
  }

  void _nextPart() {
    if (_currentPart < widget.assetPaths.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPart() {
    if (_currentPart > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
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
            tooltip: 'Buscar en todos los PDFs',
          ),
          if (_totalPages > 0)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Center(
                child: Text(
                  'Pág $_currentPage/$_totalPages | Parte ${_currentPart + 1}/${widget.assetPaths.length}',
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ),
        ],
      ),
      body: kIsWeb ? _buildWebFallback() : _buildPageView(),
      bottomNavigationBar: kIsWeb
          ? null
          : Container(
              color: AppTheme.primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: _currentPart > 0 ? _previousPart : null,
                    tooltip: 'Parte anterior',
                  ),
                  Text(
                    'Parte ${_currentPart + 1} de ${widget.assetPaths.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward, color: Colors.white),
                    onPressed: _currentPart < widget.assetPaths.length - 1
                        ? _nextPart
                        : null,
                    tooltip: 'Parte siguiente',
                  ),
                ],
              ),
            ),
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

  Widget _buildPageView() {
    return PageView.builder(
      controller: _pageController,
      physics:
          const NeverScrollableScrollPhysics(), // Deshabilitar scroll horizontal para evitar conflictos
      onPageChanged: (index) {
        setState(() {
          _currentPart = index;
          _currentPage = 1;
          _totalPages = 0;
        });
      },
      itemCount: widget.assetPaths.length,
      itemBuilder: (context, index) {
        final pdfController = _pdfControllers[index]!;
        return SfPdfViewer.asset(
          widget.assetPaths[index],
          key: ValueKey('pdf_$index'),
          controller: pdfController,
          // Modo continuo vertical sin divisiones
          pageLayoutMode: PdfPageLayoutMode.continuous,
          scrollDirection: PdfScrollDirection.vertical,
          enableDoubleTapZooming: true,
          enableTextSelection: true, // Habilitado para permitir copiar texto
          // Optimizaciones de rendimiento
          canShowScrollHead: false,
          canShowScrollStatus: false,
          canShowPaginationDialog: false,
          // Sin espacio entre páginas para apariencia continua
          pageSpacing: 0,
          // Habilitar aceleración de hardware
          enableHyperlinkNavigation: true,
          onDocumentLoaded: (details) {
            if (mounted && index == _currentPart) {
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
                  content: Text(
                      'Error cargando parte ${index + 1}: ${details.description}'),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 3),
                ),
              );
            }
          },
          onPageChanged: (details) {
            if (mounted && index == _currentPart) {
              setState(() => _currentPage = details.newPageNumber);
            }
          },
        );
      },
    );
  }

  void _showSearchDialog() {
    _searchCtrl.clear();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Buscar en todos los PDFs'),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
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
                  onSubmitted: (value) async {
                    if (value.isNotEmpty) {
                      await _searchInAllParts(value);
                      setDialogState(() {});
                    }
                  },
                ),
                const SizedBox(height: 16),
                if (_isSearching)
                  const Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 8),
                      Text('Buscando en todas las partes...'),
                    ],
                  ),
                if (!_isSearching && _allMatches.isNotEmpty)
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () {
                              _previousMatch();
                              setDialogState(() {});
                            },
                            tooltip: 'Anterior',
                          ),
                          Text(
                            '${_currentMatchIndex + 1} / ${_allMatches.length} resultados',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward),
                            onPressed: () {
                              _nextMatch();
                              setDialogState(() {});
                            },
                            tooltip: 'Siguiente',
                          ),
                        ],
                      ),
                      const Divider(),
                      const Text('Resultados por parte:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 150,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: widget.assetPaths.length,
                          itemBuilder: (context, partIndex) {
                            final matchesInPart = _allMatches
                                .where((m) => m.partIndex == partIndex)
                                .length;
                            if (matchesInPart == 0)
                              return const SizedBox.shrink();

                            return ListTile(
                              dense: true,
                              leading:
                                  const Icon(Icons.picture_as_pdf, size: 20),
                              title: Text('Parte ${partIndex + 1}'),
                              trailing: Text(
                                  '$matchesInPart resultado${matchesInPart > 1 ? 's' : ''}'),
                              onTap: () {
                                final firstMatchIndex = _allMatches.indexWhere(
                                    (m) => m.partIndex == partIndex);
                                if (firstMatchIndex >= 0) {
                                  _navigateToMatch(firstMatchIndex);
                                  setDialogState(() {});
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                if (!_isSearching &&
                    _allMatches.isEmpty &&
                    _searchCtrl.text.isNotEmpty)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'No se encontraron resultados',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                for (var controller in _pdfControllers.values) {
                  controller.clearSelection();
                }
                _searchCtrl.clear();
                _allMatches.clear();
                _currentMatchIndex = -1;
                Navigator.of(ctx).pop();
              },
              child: const Text('Cerrar'),
            ),
            ElevatedButton(
              onPressed: _isSearching
                  ? null
                  : () async {
                      final query = _searchCtrl.text.trim();
                      if (query.isNotEmpty) {
                        await _searchInAllParts(query);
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

// Clase auxiliar para almacenar coincidencias de búsqueda
class SearchMatch {
  final int partIndex;
  final int matchIndex;
  final String partName;

  SearchMatch({
    required this.partIndex,
    required this.matchIndex,
    required this.partName,
  });
}
