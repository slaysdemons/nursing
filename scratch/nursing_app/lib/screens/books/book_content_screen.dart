import 'package:flutter/material.dart';
import '../../models/nanda_model.dart';
import '../../models/noc_model.dart';
import '../../models/nic_model.dart';
import '../../theme/app_theme.dart';
import 'pdf_viewer_screen.dart';

enum BookType { nanda, noc, nic }

class BookContentScreen extends StatefulWidget {
  final String title;
  final BookType bookType;
  final List<dynamic> data;
  final String? pdfPath;

  const BookContentScreen({
    super.key,
    required this.title,
    required this.bookType,
    required this.data,
    this.pdfPath,
  });

  @override
  State<BookContentScreen> createState() => _BookContentScreenState();
}

class _BookContentScreenState extends State<BookContentScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<dynamic> _filteredData = [];

  @override
  void initState() {
    super.initState();
    _filteredData = widget.data;
  }

  void _filterData(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredData = widget.data;
      } else {
        final lowerQuery = query.toLowerCase();
        _filteredData = widget.data.where((item) {
          if (item is NandaDiagnosis) {
            return item.code.toLowerCase().contains(lowerQuery) ||
                item.label.toLowerCase().contains(lowerQuery) ||
                item.definition.toLowerCase().contains(lowerQuery);
          } else if (item is NocResult) {
            return item.code.toLowerCase().contains(lowerQuery) ||
                item.name.toLowerCase().contains(lowerQuery) ||
                item.definition.toLowerCase().contains(lowerQuery);
          } else if (item is NicIntervention) {
            return item.code.toLowerCase().contains(lowerQuery) ||
                item.name.toLowerCase().contains(lowerQuery) ||
                item.definition.toLowerCase().contains(lowerQuery);
          }
          return false;
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          if (widget.pdfPath != null)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              tooltip: 'Ver PDF Original',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PdfViewerScreen(
                      assetPath: widget.pdfPath!,
                      title: widget.title,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar en ${widget.title}...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filterData('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.grey.shade50,
              ),
              onChanged: _filterData,
            ),
          ),
          Expanded(
            child: _filteredData.isEmpty
                ? const Center(child: Text('No se encontraron resultados'))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredData.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final item = _filteredData[index];
                      if (item is NandaDiagnosis) return _buildNandaItem(item);
                      if (item is NocResult) return _buildNocItem(item);
                      if (item is NicIntervention) return _buildNicItem(item);
                      return const SizedBox.shrink();
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildNandaItem(NandaDiagnosis item) {
    return ExpansionTile(
      leading: CircleAvatar(
        backgroundColor: AppTheme.primaryColor,
        child: Text(
          item.code,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ),
      title:
          Text(item.label, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(
        item.definition,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailSection('Definición', item.definition),
              _buildListSection(
                  'Características Definitorias', item.definingCharacteristics),
              _buildListSection('Factores Relacionados', item.relatedFactors),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNocItem(NocResult item) {
    return ExpansionTile(
      leading: CircleAvatar(
        backgroundColor: AppTheme.successColor,
        child: Text(
          item.code,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ),
      title:
          Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(
        item.definition,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailSection('Definición', item.definition),
              _buildListSection('Indicadores', item.indicators),
              _buildDetailSection('Escala', item.scale),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNicItem(NicIntervention item) {
    return ExpansionTile(
      leading: CircleAvatar(
        backgroundColor: AppTheme.accentColor,
        child: Text(
          item.code,
          style: const TextStyle(color: Colors.white, fontSize: 10),
        ),
      ),
      title:
          Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(
        item.definition,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDetailSection('Definición', item.definition),
              _buildListSection('Actividades', item.activities),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailSection(String title, String content) {
    if (content.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 4),
          Text(content),
        ],
      ),
    );
  }

  Widget _buildListSection(String title, List<String> items) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
          ),
          const SizedBox(height: 4),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Expanded(child: Text(item)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
