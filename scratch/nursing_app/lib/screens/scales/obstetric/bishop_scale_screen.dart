import 'package:flutter/material.dart';
import '../../../services/scales_service.dart';

class BishopScaleScreen extends StatefulWidget {
  const BishopScaleScreen({super.key});

  @override
  State<BishopScaleScreen> createState() => _BishopScaleScreenState();
}

class _BishopScaleScreenState extends State<BishopScaleScreen> {
  final _service = ScalesService();
  int _dilation = 0;
  int _effacement = 0;
  int _station = 0;
  int _consistency = 0;
  int _position = 0;

  void _calculate() {
    final total = _dilation + _effacement + _station + _consistency + _position;
    String interpretation;
    if (total >= 8) {
      interpretation = 'Cérvix favorable para inducción';
    } else {
      interpretation = 'Cérvix desfavorable - considerar maduración cervical';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Escala de Bishop'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Puntaje: $total/13',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            Text(interpretation,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center),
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
      scaleType: 'bishop',
      score: total,
      interpretation: interpretation,
      details: {
        'dilation': _dilation,
        'effacement': _effacement,
        'station': _station,
        'consistency': _consistency,
        'position': _position,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escala de Bishop')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCriteria(
              'Dilatación cervical',
              _dilation,
              (v) => setState(() => _dilation = v),
              3,
              ['Cerrado', '1-2 cm', '3-4 cm', '≥5 cm']),
          _buildCriteria(
              'Borramiento',
              _effacement,
              (v) => setState(() => _effacement = v),
              3,
              ['0-30%', '40-50%', '60-70%', '≥80%']),
          _buildCriteria(
              'Estación fetal',
              _station,
              (v) => setState(() => _station = v),
              3,
              ['-3', '-2', '-1/0', '+1/+2']),
          _buildCriteria(
              'Consistencia',
              _consistency,
              (v) => setState(() => _consistency = v),
              2,
              ['Firme', 'Media', 'Blanda']),
          _buildCriteria(
              'Posición',
              _position,
              (v) => setState(() => _position = v),
              2,
              ['Posterior', 'Media', 'Anterior']),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calcular Bishop'),
          ),
        ],
      ),
    );
  }

  Widget _buildCriteria(String title, int value, Function(int) onChanged,
      int maxValue, List<String> labels) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ...List.generate(maxValue + 1, (i) {
              return RadioListTile<int>(
                title: Text('$i - ${labels[i]}'),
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
