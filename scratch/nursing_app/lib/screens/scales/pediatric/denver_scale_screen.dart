import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class DenverScaleScreen extends StatelessWidget {
  const DenverScaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Test de Denver II')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.psychology,
                        color: AppTheme.primaryColor, size: 48),
                    SizedBox(height: 12),
                    Text(
                      'Evaluación del Desarrollo Infantil',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'El Test de Denver II evalúa 4 áreas del desarrollo',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            _buildArea(
                'Personal-Social', 'Interacción con personas', Icons.people),
            _buildArea('Motor Fino-Adaptativo', 'Coordinación ojo-mano',
                Icons.touch_app),
            _buildArea('Lenguaje', 'Comunicación y comprensión',
                Icons.record_voice_over),
            _buildArea(
                'Motor Grueso', 'Movimientos corporales', Icons.directions_run),
            const Spacer(),
            const Card(
              color: Colors.orange,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Nota: Esta escala requiere materiales específicos y entrenamiento. Consulte el manual completo para administración.',
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildArea(String title, String description, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppTheme.primaryColor, size: 32),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
      ),
    );
  }
}
