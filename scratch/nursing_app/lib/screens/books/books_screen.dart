import 'package:flutter/material.dart';
import 'package:nursing_app/theme/app_theme.dart';
import 'pdf_viewer_screen.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({super.key});

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Libros'),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildBookCard(
                    title: 'NANDA',
                    subtitle: 'Diagnósticos de Enfermería',
                    edition: '2024-2026',
                    color: AppTheme.primaryColor,
                    onTap: () =>
                        _navigateToPdf('NANDA', 'assets/pdfs/sample.pdf'),
                  ),
                  const SizedBox(height: 16),
                  _buildBookCard(
                    title: 'NOC',
                    subtitle: 'Clasificación de Resultados de Enfermería',
                    edition: 'Séptima Edición',
                    color: AppTheme.successColor,
                    onTap: () => _navigateToPdf('NOC', 'assets/pdfs/NOC.pdf'),
                  ),
                  const SizedBox(height: 16),
                  _buildBookCard(
                    title: 'NIC',
                    subtitle: 'Clasificación de Intervenciones de Enfermería',
                    edition: 'Octava Edición',
                    color: AppTheme.accentColor,
                    onTap: () => _navigateToPdf('NIC', 'assets/pdfs/NIC.pdf'),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildBookCard({
    required String title,
    required String subtitle,
    required String edition,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 140,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              Text(
                edition,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToPdf(String title, String pdfPath) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PdfViewerScreen(
          title: title,
          assetPath: pdfPath,
        ),
      ),
    );
  }
}
