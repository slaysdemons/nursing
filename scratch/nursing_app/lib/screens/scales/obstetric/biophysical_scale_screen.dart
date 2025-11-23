import 'package:flutter/material.dart';
import '../../../services/scales_service.dart';

class BiophysicalScaleScreen extends StatefulWidget {
  const BiophysicalScaleScreen({super.key});

  @override
  State<BiophysicalScaleScreen> createState() => _BiophysicalScaleScreenState();
}

class _BiophysicalScaleScreenState extends State<BiophysicalScaleScreen> {
  final _service = ScalesService();
  int _breathing = 0;
  int _movement = 0;
  int _tone = 0;
  int _fluid = 0;
  int _nst = 0;

  void _calculate() {
    final total = _breathing + _movement + _tone + _fluid + _nst;
    String interpretation;
    if (total >= 8) {
      interpretation = 'Normal - Bajo riesgo';
    } else if (total == 6) {
      interpretation = 'Sospechoso - Reevaluar';
    } else {
      interpretation = 'Anormal - Considerar intervención';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Perfil Biofísico'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Puntaje: $total/10',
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
      scaleType: 'biophysical',
      score: total,
      interpretation: interpretation,
      details: {
        'breathing': _breathing,
        'movement': _movement,
        'tone': _tone,
        'fluid': _fluid,
        'nst': _nst,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil Biofísico Fetal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCriteria('Movimientos respiratorios', _breathing,
              (v) => setState(() => _breathing = v)),
          _buildCriteria('Movimientos corporales', _movement,
              (v) => setState(() => _movement = v)),
          _buildCriteria('Tono fetal', _tone, (v) => setState(() => _tone = v)),
          _buildCriteria('Volumen líquido amniótico', _fluid,
              (v) => setState(() => _fluid = v)),
          _buildCriteria('Reactividad cardíaca (NST)', _nst,
              (v) => setState(() => _nst = v)),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calcular Perfil'),
          ),
        ],
      ),
    );
  }

  Widget _buildCriteria(String title, int value, Function(int) onChanged) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<int>(
              title: const Text('0 - Ausente/Anormal'),
              value: 0,
              groupValue: value,
              onChanged: (v) => onChanged(v!),
              dense: true,
            ),
            RadioListTile<int>(
              title: const Text('2 - Presente/Normal'),
              value: 2,
              groupValue: value,
              onChanged: (v) => onChanged(v!),
              dense: true,
            ),
          ],
        ),
      ),
    );
  }
}
