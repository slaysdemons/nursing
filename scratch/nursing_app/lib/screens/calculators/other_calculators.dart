import 'package:flutter/material.dart';

import '../../services/calculator_service.dart';
import '../../theme/app_theme.dart';

// --- Calculadora de Goteo ---
class DripCalculatorScreen extends StatefulWidget {
  const DripCalculatorScreen({super.key});

  @override
  State<DripCalculatorScreen> createState() => _DripCalculatorScreenState();
}

class _DripCalculatorScreenState extends State<DripCalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _volumeController = TextEditingController();
  final _timeController = TextEditingController();
  final _service = CalculatorService();
  int _dropFactor = 20; // 20 para macrogotas, 60 para microgotas
  Map<String, dynamic>? _result;

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;

    final result = _service.calculateDrip(
      volume: double.parse(_volumeController.text),
      time: double.parse(_timeController.text),
      dropFactor: _dropFactor,
    );

    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Goteo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _volumeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Volumen Total (ml)',
                  suffixText: 'ml',
                ),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _timeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tiempo (horas)',
                  suffixText: 'hrs',
                ),
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _dropFactor,
                decoration:
                    const InputDecoration(labelText: 'Equipo de Venoclisis'),
                items: const [
                  DropdownMenuItem(
                      value: 20, child: Text('Macrogotero (20 gts/ml)')),
                  DropdownMenuItem(
                      value: 15, child: Text('Macrogotero (15 gts/ml)')),
                  DropdownMenuItem(
                      value: 10, child: Text('Macrogotero (10 gts/ml)')),
                  DropdownMenuItem(
                      value: 60, child: Text('Microgotero (60 gts/ml)')),
                ],
                onChanged: (v) => setState(() => _dropFactor = v!),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _calculate,
                child: const Text('Calcular Goteo'),
              ),
              if (_result != null) ...[
                const SizedBox(height: 24),
                _ResultCard(
                  title: 'Velocidad de Infusión',
                  content: _result!['interpretation'],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// --- Calculadora de Fecha Probable de Parto ---
class DueDateCalculatorScreen extends StatefulWidget {
  const DueDateCalculatorScreen({super.key});

  @override
  State<DueDateCalculatorScreen> createState() =>
      _DueDateCalculatorScreenState();
}

class _DueDateCalculatorScreenState extends State<DueDateCalculatorScreen> {
  final _dayController = TextEditingController();
  final _monthController = TextEditingController();
  final _yearController = TextEditingController();
  final _service = CalculatorService();
  Map<String, dynamic>? _result;

  @override
  void initState() {
    super.initState();
    // No pre-fill, user wants empty fields with hints
  }

  void _calculate() {
    final day = int.tryParse(_dayController.text);
    final month = int.tryParse(_monthController.text);
    final year = int.tryParse(_yearController.text);

    if (day == null || month == null || year == null) return;

    final fur = DateTime(year, month, day);
    final result = _service.calculateDueDate(fur);
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fecha Probable de Parto'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Row(
              children: [
                Icon(Icons.calendar_today, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Fecha de Última Menstruación (FUM)',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Día',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _dayController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'DD',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Mes',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _monthController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'MM',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Año',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _yearController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          hintText: 'AAAA',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12)),
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Calcular',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Fecha Probable de Parto (FPP)',
                          style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 8),
                      Text(
                        _result!['interpretation'],
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text('Regla de Naegele: +280 días desde FUM'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Semanas de Gestación',
                          style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            _result!['gestationalAge']
                                .toString()
                                .split(' ')
                                .first,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'semanas',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              OutlinedButton(
                onPressed: () {
                  // Guardar en historial logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Guardado en historial')),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  side: const BorderSide(color: Colors.blue),
                ),
                child: const Text('Guardar en Historial',
                    style: TextStyle(color: Colors.blue)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- Calculadora de IMC ---
class BMICalculatorScreen extends StatefulWidget {
  const BMICalculatorScreen({super.key});

  @override
  State<BMICalculatorScreen> createState() => _BMICalculatorScreenState();
}

class _BMICalculatorScreenState extends State<BMICalculatorScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _service = CalculatorService();
  Map<String, dynamic>? _result;

  void _calculate() {
    if (_weightController.text.isEmpty || _heightController.text.isEmpty)
      return;

    final result = _service.calculateBMI(
      weight: double.parse(_weightController.text),
      height: double.parse(_heightController.text),
    );
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Índice de Masa Corporal')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Peso (kg)'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: 'Altura (m) - Ej: 1.70'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calcular IMC'),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              _ResultCard(
                title: 'IMC: ${_result!['bmi']}',
                content: _result!['interpretation'],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- Calculadora de PAM (Presión Arterial Media) ---
class MAPCalculatorScreen extends StatefulWidget {
  const MAPCalculatorScreen({super.key});

  @override
  State<MAPCalculatorScreen> createState() => _MAPCalculatorScreenState();
}

class _MAPCalculatorScreenState extends State<MAPCalculatorScreen> {
  final _systolicController = TextEditingController();
  final _diastolicController = TextEditingController();
  final _service = CalculatorService();
  Map<String, dynamic>? _result;

  void _calculate() {
    if (_systolicController.text.isEmpty || _diastolicController.text.isEmpty)
      return;

    final result = _service.calculateMAP(
      systolic: int.parse(_systolicController.text),
      diastolic: int.parse(_diastolicController.text),
    );
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Presión Arterial Media')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: _diastolicController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Diastólica (mmHg)'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _systolicController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Sistólica (mmHg)'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calcular PAM'),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              _ResultCard(
                title: 'PAM: ${_result!['map']} mmHg',
                content: _result!['interpretation'],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- Calculadora de Pérdidas Insensibles ---
class InsensibleLossCalculatorScreen extends StatefulWidget {
  const InsensibleLossCalculatorScreen({super.key});

  @override
  State<InsensibleLossCalculatorScreen> createState() =>
      _InsensibleLossCalculatorScreenState();
}

class _InsensibleLossCalculatorScreenState
    extends State<InsensibleLossCalculatorScreen> {
  final _weightController = TextEditingController();
  final _hoursController = TextEditingController();

  final _service = CalculatorService();
  bool _hasFever = false;
  bool _isSweating = false;
  Map<String, dynamic>? _result;

  void _calculate() {
    if (_weightController.text.isEmpty || _hoursController.text.isEmpty) return;

    final result = _service.calculateInsensibleLoss(
      weight: double.parse(_weightController.text),
      hours: int.parse(_hoursController.text),
      hasFever: _hasFever,
      isSweating: _isSweating,
    );
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pérdidas Insensibles')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextFormField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Peso (kg)'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _hoursController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Horas (Duración)'),
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('¿Tiene Fiebre? (>38°C)'),
              value: _hasFever,
              onChanged: (v) => setState(() => _hasFever = v),
            ),
            SwitchListTile(
              title: const Text('¿Sudoración excesiva?'),
              value: _isSweating,
              onChanged: (v) => setState(() => _isSweating = v),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text('Calcular Pérdidas'),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              _ResultCard(
                title: 'Total: ${_result!['totalLoss']} ml',
                content:
                    'Basal: ${_result!['basalLoss']} ml\nAdicional: ${_result!['additionalLoss']} ml',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Widget auxiliar para resultados
class _ResultCard extends StatelessWidget {
  final String title;
  final String content;
  final String? subtitle;

  const _ResultCard(
      {required this.title, required this.content, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.successColor.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(subtitle!,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
            const SizedBox(height: 8),
            Text(content, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
