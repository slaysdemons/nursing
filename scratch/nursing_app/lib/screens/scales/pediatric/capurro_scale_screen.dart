import 'package:flutter/material.dart';
import '../../../services/scales_service.dart';

class CapurroScaleScreen extends StatefulWidget {
  const CapurroScaleScreen({super.key});

  @override
  State<CapurroScaleScreen> createState() => _CapurroScaleScreenState();
}

class _CapurroScaleScreenState extends State<CapurroScaleScreen> {
  final _service = ScalesService();
  int _nippleFormation = 0;
  int _skinTexture = 0;
  int _earShape = 0;
  int _breastSize = 0;
  int _plantarCreases = 0;

  void _calculate() {
    final total = _nippleFormation +
        _skinTexture +
        _earShape +
        _breastSize +
        _plantarCreases;
    final gestationalAge = 204 + total;
    final weeks = gestationalAge / 7;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edad Gestacional'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${weeks.toStringAsFixed(1)} semanas',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            Text('Puntaje: $total',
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
      scaleType: 'capurro',
      score: total,
      interpretation: '${weeks.toStringAsFixed(1)} semanas',
      details: {
        'nipple_formation': _nippleFormation,
        'skin_texture': _skinTexture,
        'ear_shape': _earShape,
        'breast_size': _breastSize,
        'plantar_creases': _plantarCreases,
        'total_score': total,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escala de Capurro')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSlider(
            'Formación del pezón',
            _nippleFormation,
            (v) => setState(() => _nippleFormation = v),
            imagePath: 'assets/images/capurro_nipple.png',
          ),
          _buildSlider(
            'Textura de la piel',
            _skinTexture,
            (v) => setState(() => _skinTexture = v),
            imagePath: 'assets/images/capurro_skin.png',
          ),
          _buildSlider(
            'Forma de la oreja',
            _earShape,
            (v) => setState(() => _earShape = v),
            imagePath: 'assets/images/capurro_ear.png',
          ),
          _buildSlider(
            'Tamaño de la glándula mamaria',
            _breastSize,
            (v) => setState(() => _breastSize = v),
            imagePath: 'assets/images/capurro_breast.png',
          ),
          _buildSlider(
            'Pliegues plantares',
            _plantarCreases,
            (v) => setState(() => _plantarCreases = v),
            imagePath: 'assets/images/capurro_plantar.png',
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calcular Edad Gestacional'),
          ),
        ],
      ),
    );
  }

  Widget _buildSlider(String title, int value, Function(int) onChanged,
      {String? imagePath}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            if (imagePath != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 300,
                      color: Colors.grey[200],
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image_not_supported,
                                size: 40, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('Imagen de referencia',
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
            ],
            Slider(
              value: value.toDouble(),
              min: 0,
              max: 4,
              divisions: 4,
              label: value.toString(),
              onChanged: (v) => onChanged(v.toInt()),
            ),
            Text('Valor: $value', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
