import 'dart:convert';
import '../database/database_helper.dart';
import '../models/scale_result_model.dart';
import '../utils/constants.dart';

class ScalesService {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Escala de Coma de Glasgow
  Map<String, dynamic> calculateGlasgow({
    required int eyeOpening,
    required int verbalResponse,
    required int motorResponse,
  }) {
    final score = eyeOpening + verbalResponse + motorResponse;
    String interpretation;

    if (score >= 13) {
      interpretation = 'Traumatismo craneoencefálico leve';
    } else if (score >= 9) {
      interpretation = 'Traumatismo craneoencefálico moderado';
    } else {
      interpretation = 'Traumatismo craneoencefálico grave';
    }

    return {
      'score': score,
      'interpretation': interpretation,
      'details': {
        'eye_opening': eyeOpening,
        'verbal_response': verbalResponse,
        'motor_response': motorResponse,
      }
    };
  }

  // Escala RASS
  Map<String, dynamic> calculateRASS(int level) {
    String interpretation;

    switch (level) {
      case 4:
        interpretation = 'Combativo - Violento, peligro para el personal';
        break;
      case 3:
        interpretation = 'Muy agitado - Agresivo, intenta retirarse tubos';
        break;
      case 2:
        interpretation = 'Agitado - Movimientos frecuentes sin propósito';
        break;
      case 1:
        interpretation = 'Inquieto - Ansioso, movimientos no agresivos';
        break;
      case 0:
        interpretation = 'Alerta y tranquilo';
        break;
      case -1:
        interpretation = 'Somnoliento - No totalmente alerta';
        break;
      case -2:
        interpretation = 'Sedación leve - Se despierta brevemente con contacto visual';
        break;
      case -3:
        interpretation = 'Sedación moderada - Movimiento a estimulación verbal';
        break;
      case -4:
        interpretation = 'Sedación profunda - Sin respuesta a voz, movimiento a estimulación física';
        break;
      case -5:
        interpretation = 'No despertable - Sin respuesta a voz ni estimulación física';
        break;
      default:
        interpretation = 'Nivel no válido';
    }

    return {'score': level, 'interpretation': interpretation};
  }

  // Escala Visual Analógica (VAS) - Dolor
  Map<String, dynamic> calculateVAS(int level) {
    String interpretation;

    if (level == 0) {
      interpretation = 'Sin dolor';
    } else if (level <= 3) {
      interpretation = 'Dolor leve';
    } else if (level <= 6) {
      interpretation = 'Dolor moderado';
    } else {
      interpretation = 'Dolor severo';
    }

    return {'score': level, 'interpretation': interpretation};
  }

  // Escala de Borg (Esfuerzo Percibido)
  Map<String, dynamic> calculateBorg(int level) {
    String interpretation;

    if (level <= 9) {
      interpretation = 'Muy, muy ligero';
    } else if (level <= 11) {
      interpretation = 'Muy ligero';
    } else if (level <= 13) {
      interpretation = 'Ligero';
    } else if (level <= 15) {
      interpretation = 'Algo pesado';
    } else if (level <= 17) {
      interpretation = 'Pesado';
    } else if (level <= 19) {
      interpretation = 'Muy pesado';
    } else {
      interpretation = 'Muy, muy pesado';
    }

    return {'score': level, 'interpretation': interpretation};
  }

  // Escala de Apgar
  Map<String, dynamic> calculateApgar({
    required int heartRate,
    required int respiratoryEffort,
    required int muscleTone,
    required int reflexResponse,
    required int color,
  }) {
    final score = heartRate + respiratoryEffort + muscleTone + reflexResponse + color;
    String interpretation;

    if (score >= 7) {
      interpretation = 'Normal - Recién nacido vigoroso';
    } else if (score >= 4) {
      interpretation = 'Asfixia leve a moderada - Requiere estimulación';
    } else {
      interpretation = 'Asfixia severa - Reanimación inmediata';
    }

    return {
      'score': score,
      'interpretation': interpretation,
      'details': {
        'heart_rate': heartRate,
        'respiratory_effort': respiratoryEffort,
        'muscle_tone': muscleTone,
        'reflex_response': reflexResponse,
        'color': color,
      }
    };
  }

  // Escala FLACC (Dolor Pediátrico)
  Map<String, dynamic> calculateFLACC({
    required int face,
    required int legs,
    required int activity,
    required int cry,
    required int consolability,
  }) {
    final score = face + legs + activity + cry + consolability;
    String interpretation;

    if (score == 0) {
      interpretation = 'Relajado y confortable';
    } else if (score <= 3) {
      interpretation = 'Incomodidad leve';
    } else if (score <= 6) {
      interpretation = 'Dolor moderado';
    } else {
      interpretation = 'Dolor severo o incomodidad/dolor';
    }

    return {
      'score': score,
      'interpretation': interpretation,
      'details': {
        'face': face,
        'legs': legs,
        'activity': activity,
        'cry': cry,
        'consolability': consolability,
      }
    };
  }

  // Escala de Capurro (Edad Gestacional)
  Map<String, dynamic> calculateCapurro({
    required int skinTexture,
    required int breastForm,
    required int earForm,
    required int nippleSize,
    required int plantar,
  }) {
    final totalPoints = skinTexture + breastForm + earForm + nippleSize + plantar;
    final gestationalAge = 204 + totalPoints;
    final weeks = gestationalAge / 7;

    String interpretation;
    if (weeks < 37) {
      interpretation = 'Pretérmino';
    } else if (weeks <= 42) {
      interpretation = 'A término';
    } else {
      interpretation = 'Postérmino';
    }

    return {
      'score': weeks.toInt(),
      'interpretation': '$interpretation - ${weeks.toStringAsFixed(1)} semanas',
      'details': {
        'skin_texture': skinTexture,
        'breast_form': breastForm,
        'ear_form': earForm,
        'nipple_size': nippleSize,
        'plantar': plantar,
      }
    };
  }

  // Escala de Bishop
  Map<String, dynamic> calculateBishop({
    required int dilation,
    required int effacement,
    required int station,
    required int consistency,
    required int position,
  }) {
    final score = dilation + effacement + station + consistency + position;
    String interpretation;

    if (score >= 9) {
      interpretation = 'Muy favorable - Alta probabilidad de parto vaginal exitoso';
    } else if (score >= 6) {
      interpretation = 'Favorable - Buena probabilidad de parto vaginal';
    } else if (score >= 3) {
      interpretation = 'Intermedio - Puede requerir maduración cervical';
    } else {
      interpretation = 'Desfavorable - Requiere maduración cervical';
    }

    return {
      'score': score,
      'interpretation': interpretation,
      'details': {
        'dilation': dilation,
        'effacement': effacement,
        'station': station,
        'consistency': consistency,
        'position': position,
      }
    };
  }

  // Perfil Biofísico Fetal
  Map<String, dynamic> calculateBiophysicalProfile({
    required int nonStressTest,
    required int fetalMovement,
    required int fetalBreathing,
    required int fetalTone,
    required int amnioticFluid,
  }) {
    final score = nonStressTest + fetalMovement + fetalBreathing + fetalTone + amnioticFluid;
    String interpretation;

    if (score >= 8) {
      interpretation = 'Normal - Bajo riesgo de asfixia';
    } else if (score >= 6) {
      interpretation = 'Equívoco - Posible asfixia crónica';
    } else if (score >= 4) {
      interpretation = 'Anormal - Probable asfixia crónica';
    } else {
      interpretation = 'Anormal - Asfixia casi segura';
    }

    return {
      'score': score,
      'interpretation': interpretation,
      'details': {
        'nst': nonStressTest,
        'movement': fetalMovement,
        'breathing': fetalBreathing,
        'tone': fetalTone,
        'fluid': amnioticFluid,
      }
    };
  }

  // Guardar resultado
  Future<void> saveResult({
    required String scaleType,
    required int score,
    required String interpretation,
    Map<String, dynamic>? details,
  }) async {
    final result = ScaleResult(
      scaleType: scaleType,
      score: score,
      interpretation: interpretation,
      details: details != null ? jsonEncode(details) : '',
    );

    await _db.insert(AppConstants.tableScaleResults, result.toMap());
  }

  // Obtener resultados
  Future<List<ScaleResult>> getResults({String? scaleType}) async {
    List<Map<String, dynamic>> results;

    if (scaleType != null) {
      results = await _db.query(
        AppConstants.tableScaleResults,
        where: 'scale_type = ?',
        whereArgs: [scaleType],
      );
    } else {
      results = await _db.queryAll(AppConstants.tableScaleResults);
    }

    return results.map((map) => ScaleResult.fromMap(map)).toList();
  }
}
