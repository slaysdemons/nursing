import 'dart:convert';
import '../database/database_helper.dart';
import '../models/calculation_history.dart';
import '../utils/constants.dart';

class CalculatorService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Calculadora de dosis
  Map<String, dynamic> calculateDose({
    required double prescribed,
    required double available,
    required double quantity,
  }) {
    final dose = (prescribed / available) * quantity;
    return {
      'dose': dose.toStringAsFixed(2),
      'interpretation': 'Administrar ${dose.toStringAsFixed(2)} ml',
    };
  }

  // Calculadora de goteo
  Map<String, dynamic> calculateDrip({
    required double volume,
    required double time,
    required int dropFactor, // gotas/ml (normalmente 20)
  }) {
    final dropsPerMinute = (volume * dropFactor) / (time * 60);
    final mlPerHour = volume / time;

    return {
      'drops_per_minute': dropsPerMinute.toStringAsFixed(0),
      'ml_per_hour': mlPerHour.toStringAsFixed(1),
      'interpretation':
          '${dropsPerMinute.toStringAsFixed(0)} gotas/min o ${mlPerHour.toStringAsFixed(1)} ml/h',
    };
  }

  // Calculadora de fecha de parto (Regla de Naegele)
  Map<String, dynamic> calculateDueDate(DateTime lastPeriod) {
    final deliveryDate = lastPeriod.add(const Duration(days: 280));
    final weeks = DateTime.now().difference(lastPeriod).inDays ~/ 7;

    return {
      'delivery_date': deliveryDate.toIso8601String(),
      'current_weeks': weeks.toString(),
      'interpretation':
          'Fecha probable de parto: ${deliveryDate.day}/${deliveryDate.month}/${deliveryDate.year}. Semanas de gestación: $weeks',
      'gestationalAge': '$weeks semanas',
    };
  }

  // Calculadora de IMC
  Map<String, dynamic> calculateBMI({
    required double weight,
    required double height,
  }) {
    final bmi = weight / ((height / 100) * (height / 100));
    String category;

    if (bmi < 18.5) {
      category = 'Bajo peso';
    } else if (bmi < 25) {
      category = 'Normal';
    } else if (bmi < 30) {
      category = 'Sobrepeso';
    } else if (bmi < 35) {
      category = 'ObObesidad grado I';
    } else if (bmi < 40) {
      category = 'Obesidad grado II';
    } else {
      category = 'Obesidad grado III';
    }

    return {
      'bmi': bmi.toStringAsFixed(1),
      'category': category,
      'interpretation': 'IMC: ${bmi.toStringAsFixed(1)} - $category',
    };
  }

  // Calculadora de Presión Media Arterial
  Map<String, dynamic> calculateMAP({
    required int systolic,
    required int diastolic,
  }) {
    final map = (systolic + 2 * diastolic) / 3;
    String interpretation;

    if (map < 70) {
      interpretation = 'Hipotensión - Riesgo de hipoperfusión';
    } else if (map <= 100) {
      interpretation = 'Normal - Perfusión adecuada';
    } else {
      interpretation = 'Hipertensión - Riesgo de daño vascular';
    }

    return {
      'map': map.toStringAsFixed(0),
      'interpretation': 'PAM: ${map.toStringAsFixed(0)} mmHg - $interpretation',
    };
  }

  // Calculadora de Pérdidas Insensibles
  Map<String, dynamic> calculateInsensibleLoss({
    required double weight,
    required int hours,
    bool hasFever = false,
    bool isSweating = false,
  }) {
    // Fórmula basal aproximada: 0.5 ml/kg/hora
    double basalLoss = 0.5 * weight * hours;
    double additionalLoss = 0;

    // Fiebre: +10% de pérdidas basales (simplificado si no hay temperatura exacta)
    if (hasFever) {
      additionalLoss += basalLoss * 0.10;
    }

    // Sudoración: +20% de pérdidas basales
    if (isSweating) {
      additionalLoss += basalLoss * 0.20;
    }

    double totalLoss = basalLoss + additionalLoss;

    return {
      'totalLoss': totalLoss.toStringAsFixed(1),
      'basalLoss': basalLoss.toStringAsFixed(1),
      'additionalLoss': additionalLoss.toStringAsFixed(1),
      'interpretation':
          'Pérdidas estimadas en $hours horas.\nBasal: ${basalLoss.toStringAsFixed(1)} ml\nAdicional: ${additionalLoss.toStringAsFixed(1)} ml',
    };
  }

  // Guardar en historial
  Future<void> saveToHistory({
    required String type,
    required Map<String, dynamic> input,
    required Map<String, dynamic> result,
  }) async {
    final history = CalculationHistory(
      type: type,
      input: jsonEncode(input),
      result: jsonEncode(result),
    );

    await _db.insert(AppConstants.tableCalculationHistory, history.toMap());
  }

  // Obtener historial
  Future<List<CalculationHistory>> getHistory({String? type}) async {
    List<Map<String, dynamic>> results;

    if (type != null) {
      results = await _db.query(
        AppConstants.tableCalculationHistory,
        where: 'type = ?',
        whereArgs: [type],
      );
    } else {
      results = await _db.queryAll(AppConstants.tableCalculationHistory);
    }

    return results.map((map) => CalculationHistory.fromMap(map)).toList();
  }

  // Limpiar historial
  Future<void> clearHistory() async {
    final db = await _db.database;
    await db.delete(AppConstants.tableCalculationHistory);
  }
}
