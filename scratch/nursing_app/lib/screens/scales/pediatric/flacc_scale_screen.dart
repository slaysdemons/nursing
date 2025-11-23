import 'package:flutter/material.dart';
import '../../../services/scales_service.dart';

class FlaccScaleScreen extends StatefulWidget {
  const FlaccScaleScreen({super.key});

  @override
  State<FlaccScaleScreen> createState() => _FlaccScaleScreenState();
}

class _FlaccScaleScreenState extends State<FlaccScaleScreen> {
  final _service = ScalesService();
  int _face = 0;
  int _legs = 0;
  int _activity = 0;
  int _cry = 0;
  int _consolability = 0;

  void _calculate() {
    final total = _face + _legs + _activity + _cry + _consolability;
    String interpretation;
    if (total == 0) {
      interpretation = 'Sin dolor';
    } else if (total <= 3) {
      interpretation = 'Dolor leve';
    } else if (total <= 6) {
      interpretation = 'Dolor moderado';
    } else {
      interpretation = 'Dolor severo';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Resultado FLACC'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Puntaje: $total/10',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            Text(interpretation,
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );

    _service.saveResult(
      scaleType: 'flacc',
      score: total,
      interpretation: interpretation,
      details: {
        'face': _face,
        'legs': _legs,
        'activity': _activity,
        'cry': _cry,
        'consolability': _consolability,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escala FLACC')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCriteria('Face (Cara)', _face, (v) => setState(() => _face = v),
              ['Relajada', 'Mueca ocasional', 'Mueca frecuente']),
          _buildCriteria(
              'Legs (Piernas)',
              _legs,
              (v) => setState(() => _legs = v),
              ['Relajadas', 'Inquietas', 'Pateando']),
          _buildCriteria(
              'Activity (Actividad)',
              _activity,
              (v) => setState(() => _activity = v),
              ['Tranquilo', 'Se retuerce', 'Arqueado/Rígido']),
          _buildCriteria('Cry (Llanto)', _cry, (v) => setState(() => _cry = v),
              ['Sin llanto', 'Quejidos', 'Llanto constante']),
          _buildCriteria(
              'Consolability',
              _consolability,
              (v) => setState(() => _consolability = v),
              ['Consolable', 'Difícil', 'Inconsolable']),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calcular'),
          ),
        ],
      ),
    );
  }

  Widget _buildCriteria(
      String title, int value, Function(int) onChanged, List<String> options) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ...List.generate(3, (i) {
              return RadioListTile<int>(
                title: Text('$i - ${options[i]}'),
                value: i,
                groupValue: value,
                onChanged: (v) => onChanged(v!),
                dense: true,
              );
            }),
          ],
        ),
      ),
    );
  }
}
