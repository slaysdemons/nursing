import 'package:flutter/material.dart';
import '../../../services/scales_service.dart';

class EpsScaleScreen extends StatefulWidget {
  const EpsScaleScreen({super.key});

  @override
  State<EpsScaleScreen> createState() => _EpsScaleScreenState();
}

class _EpsScaleScreenState extends State<EpsScaleScreen> {
  final _service = ScalesService();
  final _dilationController = TextEditingController();
  final _effacementController = TextEditingController();
  final _stationController = TextEditingController();
  final _contractionFreqController = TextEditingController();
  final _contractionDurationController = TextEditingController();

  void _calculate() {
    final dilation = double.tryParse(_dilationController.text) ?? 0;
    final effacement = double.tryParse(_effacementController.text) ?? 0;

    String interpretation;
    if (dilation >= 8) {
      interpretation = 'Fase activa avanzada';
    } else if (dilation >= 4) {
      interpretation = 'Fase activa';
    } else {
      interpretation = 'Fase latente';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Evaluación del Parto'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Dilatación: $dilation cm'),
            Text('Borramiento: $effacement%'),
            const SizedBox(height: 16),
            Text(interpretation,
                style: const TextStyle(fontWeight: FontWeight.bold)),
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
      scaleType: 'eps',
      score: dilation.toInt(),
      interpretation: interpretation,
      details: {
        'dilation': dilation,
        'effacement': effacement,
        'station': _stationController.text,
        'contraction_freq': _contractionFreqController.text,
        'contraction_duration': _contractionDurationController.text,
      },
    );
  }

  @override
  void dispose() {
    _dilationController.dispose();
    _effacementController.dispose();
    _stationController.dispose();
    _contractionFreqController.dispose();
    _contractionDurationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Evaluación del Progreso del Parto')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _dilationController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Dilatación cervical (cm)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _effacementController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Borramiento cervical (%)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _stationController,
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
              labelText: 'Estación fetal',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _contractionFreqController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Frecuencia de contracciones (min)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _contractionDurationController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Duración de contracciones (seg)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Evaluar Progreso'),
          ),
        ],
      ),
    );
  }
}
