import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../services/scales_service.dart';

class BorgScaleScreen extends StatefulWidget {
  const BorgScaleScreen({super.key});

  @override
  State<BorgScaleScreen> createState() => _BorgScaleScreenState();
}

class _BorgScaleScreenState extends State<BorgScaleScreen> {
  final _service = ScalesService();
  int _selectedLevel = 6;
  Map<String, dynamic>? _result;

  final Map<int, String> _borgLevels = {
    6: 'Sin esfuerzo',
    7: 'Extremadamente ligero',
    8: 'Extremadamente ligero',
    9: 'Muy ligero',
    10: 'Muy ligero',
    11: 'Ligero',
    12: 'Ligero',
    13: 'Algo duro',
    14: 'Algo duro',
    15: 'Duro',
    16: 'Duro',
    17: 'Muy duro',
    18: 'Muy duro',
    19: 'Extremadamente duro',
    20: 'Esfuerzo máximo',
  };

  void _calculate() {
    String interpretation;
    String details;
    Color resultColor;

    if (_selectedLevel <= 10) {
      interpretation = 'Esfuerzo muy ligero';
      details =
          'Actividad de baja intensidad. Apropiado para calentamiento o recuperación.';
      resultColor = AppTheme.successColor;
    } else if (_selectedLevel <= 13) {
      interpretation = 'Esfuerzo ligero a moderado';
      details =
          'Intensidad moderada. Apropiado para ejercicio aeróbico sostenido.';
      resultColor = AppTheme.primaryColor;
    } else if (_selectedLevel <= 16) {
      interpretation = 'Esfuerzo duro';
      details = 'Alta intensidad. Apropiado para entrenamiento de resistencia.';
      resultColor = AppTheme.warningColor;
    } else {
      interpretation = 'Esfuerzo muy duro a máximo';
      details =
          'Intensidad muy alta. Apropiado solo para intervalos cortos. Monitorear de cerca.';
      resultColor = AppTheme.errorColor;
    }

    setState(() {
      _result = {
        'score': _selectedLevel,
        'interpretation': interpretation,
        'details': details,
        'color': resultColor,
      };
    });

    _service.saveResult(
      scaleType: 'borg',
      score: _selectedLevel,
      interpretation: interpretation,
      details: {'level': _selectedLevel, 'description': details},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escala de Borg'),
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
                      Icons.fitness_center,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Escala de Percepción del Esfuerzo',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Evalúa la percepción subjetiva del esfuerzo durante el ejercicio',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Nivel de esfuerzo percibido:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ..._borgLevels.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  elevation: _selectedLevel == entry.key ? 4 : 1,
                  color: _selectedLevel == entry.key
                      ? AppTheme.primaryColor.withOpacity(0.2)
                      : null,
                  child: RadioListTile<int>(
                    title: Text(
                      '${entry.key} - ${entry.value}',
                      style: TextStyle(
                        fontWeight: _selectedLevel == entry.key
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    value: entry.key,
                    groupValue: _selectedLevel,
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
              label: const Text('Evaluar Esfuerzo'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              Card(
                color: (_result!['color'] as Color).withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.check_circle,
                        color: _result!['color'] as Color,
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Escala de Borg',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_result!['score']}/20',
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: _result!['color'] as Color,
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
