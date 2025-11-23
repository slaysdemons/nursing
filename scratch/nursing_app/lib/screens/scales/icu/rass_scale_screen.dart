import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../services/scales_service.dart';

class RassScaleScreen extends StatefulWidget {
  const RassScaleScreen({super.key});

  @override
  State<RassScaleScreen> createState() => _RassScaleScreenState();
}

class _RassScaleScreenState extends State<RassScaleScreen> {
  final _service = ScalesService();
  int _selectedLevel = 0;
  Map<String, dynamic>? _result;

  final Map<int, Map<String, String>> _rassLevels = {
    4: {
      'title': '+4 Combativo',
      'description': 'Combativo, violento, peligro inmediato para el personal'
    },
    3: {
      'title': '+3 Muy agitado',
      'description': 'Agresivo, intenta retirarse tubos o catéteres'
    },
    2: {
      'title': '+2 Agitado',
      'description':
          'Movimientos frecuentes sin propósito, lucha con el ventilador'
    },
    1: {
      'title': '+1 Inquieto',
      'description': 'Ansioso, pero movimientos no agresivos ni vigorosos'
    },
    0: {
      'title': '0 Alerta y calmado',
      'description': 'Espontáneamente alerta y calmado'
    },
    -1: {
      'title': '-1 Somnoliento',
      'description':
          'No completamente alerta, pero se mantiene despierto (>10 seg) al llamado verbal'
    },
    -2: {
      'title': '-2 Sedación leve',
      'description':
          'Despierta brevemente (<10 seg) al llamado verbal con contacto visual'
    },
    -3: {
      'title': '-3 Sedación moderada',
      'description':
          'Movimiento o apertura ocular al llamado verbal, pero sin contacto visual'
    },
    -4: {
      'title': '-4 Sedación profunda',
      'description':
          'Sin respuesta al llamado verbal, pero movimiento o apertura ocular al estímulo físico'
    },
    -5: {
      'title': '-5 No despierta',
      'description': 'Sin respuesta al llamado verbal ni al estímulo físico'
    },
  };

  void _calculate() {
    String interpretation;
    String details;

    if (_selectedLevel >= 1) {
      interpretation = 'Agitación';
      details =
          'El paciente presenta agitación. Considerar causas (dolor, delirium, hipoxia) y manejo apropiado.';
    } else if (_selectedLevel == 0) {
      interpretation = 'Estado ideal';
      details = 'El paciente está alerta y calmado. Nivel óptimo de sedación.';
    } else if (_selectedLevel >= -2) {
      interpretation = 'Sedación leve';
      details =
          'Nivel de sedación apropiado para la mayoría de pacientes en UCI.';
    } else if (_selectedLevel >= -4) {
      interpretation = 'Sedación moderada a profunda';
      details =
          'Sedación profunda. Evaluar necesidad de este nivel de sedación.';
    } else {
      interpretation = 'Sedación muy profunda';
      details =
          'Paciente no despierta. Reevaluar necesidad de sedación tan profunda.';
    }

    setState(() {
      _result = {
        'score': _selectedLevel,
        'interpretation': interpretation,
        'details': details,
      };
    });

    _service.saveResult(
      scaleType: 'rass',
      score: _selectedLevel,
      interpretation: interpretation,
      details: {'level': _selectedLevel, 'description': details},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escala RASS'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Richmond Agitation-Sedation Scale',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Evalúa el nivel de agitación o sedación del paciente',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Seleccione el nivel que mejor describe al paciente:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ..._rassLevels.entries.map((entry) {
              final level = entry.key;
              final data = entry.value;
              final isPositive = level > 0;
              final isNegative = level < 0;

              Color cardColor = AppTheme.primaryColor;
              if (isPositive) {
                cardColor = AppTheme.errorColor;
              } else if (isNegative) {
                cardColor = AppTheme.accentColor;
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  elevation: _selectedLevel == level ? 4 : 1,
                  color: _selectedLevel == level
                      ? cardColor.withOpacity(0.2)
                      : null,
                  child: RadioListTile<int>(
                    title: Text(
                      data['title']!,
                      style: TextStyle(
                        fontWeight: _selectedLevel == level
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: cardColor,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(data['description']!),
                    ),
                    value: level,
                    groupValue: _selectedLevel,
                    activeColor: cardColor,
                    onChanged: (value) {
                      setState(() => _selectedLevel = value!);
                    },
                  ),
                ),
              );
            }),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('Evaluar'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              Card(
                color: AppTheme.successColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppTheme.successColor,
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Nivel RASS',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_result!['score'] > 0 ? '+' : ''}${_result!['score']}',
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: AppTheme.secondaryColor,
                                ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _result!['interpretation'],
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _result!['details'],
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
