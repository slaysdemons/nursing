import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../services/scales_service.dart';

class ApgarScaleScreen extends StatefulWidget {
  const ApgarScaleScreen({super.key});

  @override
  State<ApgarScaleScreen> createState() => _ApgarScaleScreenState();
}

class _ApgarScaleScreenState extends State<ApgarScaleScreen> {
  final _service = ScalesService();
  int _heartRate = 2;
  int _respiratoryEffort = 2;
  int _muscleTone = 2;
  int _reflexIrritability = 2;
  int _skinColor = 2;
  Map<String, dynamic>? _result;

  void _calculate() {
    final total = _heartRate +
        _respiratoryEffort +
        _muscleTone +
        _reflexIrritability +
        _skinColor;

    String interpretation;
    String details;
    Color resultColor;

    if (total >= 7) {
      interpretation = 'Normal';
      details =
          'El recién nacido está en buenas condiciones. Continuar con cuidados de rutina.';
      resultColor = AppTheme.successColor;
    } else if (total >= 4) {
      interpretation = 'Moderadamente deprimido';
      details =
          'El recién nacido requiere asistencia. Iniciar reanimación y monitoreo estrecho.';
      resultColor = AppTheme.warningColor;
    } else {
      interpretation = 'Severamente deprimido';
      details =
          'El recién nacido requiere reanimación inmediata. Activar equipo de reanimación neonatal.';
      resultColor = AppTheme.errorColor;
    }

    setState(() {
      _result = {
        'score': total,
        'interpretation': interpretation,
        'details': details,
        'color': resultColor,
      };
    });

    _service.saveResult(
      scaleType: 'apgar',
      score: total,
      interpretation: interpretation,
      details: {
        'heart_rate': _heartRate,
        'respiratory_effort': _respiratoryEffort,
        'muscle_tone': _muscleTone,
        'reflex_irritability': _reflexIrritability,
        'skin_color': _skinColor,
        'description': details,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluación de Apgar'),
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
                      Icons.child_care,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Evaluación del Recién Nacido',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Evaluar al minuto 1 y 5 después del nacimiento',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildCriteriaCard(
              'Frecuencia Cardíaca',
              _heartRate,
              (value) => setState(() => _heartRate = value),
              {
                0: 'Ausente',
                1: '<100 lpm',
                2: '>100 lpm',
              },
              Icons.favorite,
            ),
            _buildCriteriaCard(
              'Esfuerzo Respiratorio',
              _respiratoryEffort,
              (value) => setState(() => _respiratoryEffort = value),
              {
                0: 'Ausente',
                1: 'Débil, irregular',
                2: 'Llanto vigoroso',
              },
              Icons.air,
            ),
            _buildCriteriaCard(
              'Tono Muscular',
              _muscleTone,
              (value) => setState(() => _muscleTone = value),
              {
                0: 'Flácido',
                1: 'Flexión leve',
                2: 'Movimiento activo',
              },
              Icons.accessibility_new,
            ),
            _buildCriteriaCard(
              'Irritabilidad Refleja',
              _reflexIrritability,
              (value) => setState(() => _reflexIrritability = value),
              {
                0: 'Sin respuesta',
                1: 'Mueca',
                2: 'Llanto o tos',
              },
              Icons.face,
            ),
            _buildCriteriaCard(
              'Color de Piel',
              _skinColor,
              (value) => setState(() => _skinColor = value),
              {
                0: 'Azul/Pálido',
                1: 'Cuerpo rosado, extremidades azules',
                2: 'Completamente rosado',
              },
              Icons.palette,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular Apgar'),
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
                        'Puntaje Apgar',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_result!['score']}/10',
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

  Widget _buildCriteriaCard(
    String title,
    int value,
    Function(int) onChanged,
    Map<int, String> options,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppTheme.primaryColor),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...options.entries.map((entry) {
              return RadioListTile<int>(
                title: Text('${entry.key} - ${entry.value}'),
                value: entry.key,
                groupValue: value,
                onChanged: (val) => onChanged(val!),
                dense: true,
              );
            }),
          ],
        ),
      ),
    );
  }
}
