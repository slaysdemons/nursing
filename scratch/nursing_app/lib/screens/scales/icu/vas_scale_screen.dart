import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../services/scales_service.dart';

class VasScaleScreen extends StatefulWidget {
  const VasScaleScreen({super.key});

  @override
  State<VasScaleScreen> createState() => _VasScaleScreenState();
}

class _VasScaleScreenState extends State<VasScaleScreen> {
  final _service = ScalesService();
  double _painLevel = 0;
  Map<String, dynamic>? _result;

  void _calculate() {
    String interpretation;
    String details;
    Color resultColor;

    if (_painLevel <= 3) {
      interpretation = 'Dolor leve';
      details =
          'El paciente presenta dolor leve. Considerar analgésicos no opioides.';
      resultColor = AppTheme.successColor;
    } else if (_painLevel <= 6) {
      interpretation = 'Dolor moderado';
      details =
          'El paciente presenta dolor moderado. Considerar analgésicos más potentes o combinación de fármacos.';
      resultColor = AppTheme.warningColor;
    } else {
      interpretation = 'Dolor severo';
      details =
          'El paciente presenta dolor severo. Requiere analgesia potente, considerar opioides.';
      resultColor = AppTheme.errorColor;
    }

    setState(() {
      _result = {
        'score': _painLevel.round(),
        'interpretation': interpretation,
        'details': details,
        'color': resultColor,
      };
    });

    _service.saveResult(
      scaleType: 'vas',
      score: _painLevel.round(),
      interpretation: interpretation,
      details: {'pain_level': _painLevel.round(), 'description': details},
    );
  }

  Color _getSliderColor() {
    if (_painLevel <= 3) return AppTheme.successColor;
    if (_painLevel <= 6) return AppTheme.warningColor;
    return AppTheme.errorColor;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escala Visual Analógica (VAS)'),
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
                      Icons.healing,
                      color: AppTheme.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Escala Visual Analógica del Dolor',
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Deslice para indicar el nivel de dolor del paciente',
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text(
                      'Nivel de Dolor',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _painLevel.round().toString(),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: _getSliderColor(),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            const Icon(Icons.sentiment_very_satisfied,
                                color: AppTheme.successColor, size: 32),
                            const SizedBox(height: 4),
                            Text(
                              'Sin dolor',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Icon(Icons.sentiment_very_dissatisfied,
                                color: AppTheme.errorColor, size: 32),
                            const SizedBox(height: 4),
                            Text(
                              'Dolor máximo',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: _getSliderColor(),
                        inactiveTrackColor: _getSliderColor().withOpacity(0.3),
                        thumbColor: _getSliderColor(),
                        overlayColor: _getSliderColor().withOpacity(0.2),
                        trackHeight: 8,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 16,
                        ),
                      ),
                      child: Slider(
                        value: _painLevel,
                        min: 0,
                        max: 10,
                        divisions: 10,
                        label: _painLevel.round().toString(),
                        onChanged: (value) {
                          setState(() => _painLevel = value);
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(11, (index) {
                        return Text(
                          index.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: _painLevel.round() == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: _painLevel.round() == index
                                ? _getSliderColor()
                                : Colors.grey,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPainLevelInfo(
                    '0-3',
                    'Dolor leve',
                    'Analgésicos no opioides',
                    AppTheme.successColor,
                  ),
                  const Divider(height: 24),
                  _buildPainLevelInfo(
                    '4-6',
                    'Dolor moderado',
                    'Analgésicos potentes o combinados',
                    AppTheme.warningColor,
                  ),
                  const Divider(height: 24),
                  _buildPainLevelInfo(
                    '7-10',
                    'Dolor severo',
                    'Opioides y manejo especializado',
                    AppTheme.errorColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('Evaluar Dolor'),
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
                        'Puntuación VAS',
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

  Widget _buildPainLevelInfo(
      String range, String level, String treatment, Color color) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              range,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                level,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                treatment,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
