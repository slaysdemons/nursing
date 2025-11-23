import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../utils/constants.dart';
import '../data/medical_data.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  // Memoria caché para Web
  final Map<String, List<Map<String, dynamic>>> _webData = {};
  bool _isWebDataInitialized = false;

  DatabaseHelper._init();

  Future<void> initWebData() async {
    if (_isWebDataInitialized) return;

    try {
      // Cargar NANDA
      final nandaString = await rootBundle.loadString('assets/data/nanda.json');
      final nandaList =
          List<Map<String, dynamic>>.from(json.decode(nandaString));
      // Asignar IDs si no tienen
      for (var i = 0; i < nandaList.length; i++) {
        nandaList[i]['id'] = i + 1;
      }
      _webData[AppConstants.tableDiagnoses] = nandaList;

      // Cargar NOC
      final nocString = await rootBundle.loadString('assets/data/noc.json');
      final nocList = List<Map<String, dynamic>>.from(json.decode(nocString));
      for (var i = 0; i < nocList.length; i++) {
        nocList[i]['id'] = i + 1;
      }
      _webData[AppConstants.tableNOC] = nocList;

      // Cargar NIC
      final nicString = await rootBundle.loadString('assets/data/nic.json');
      final nicList = List<Map<String, dynamic>>.from(json.decode(nicString));
      for (var i = 0; i < nicList.length; i++) {
        nicList[i]['id'] = i + 1;
      }
      _webData[AppConstants.tableNIC] = nicList;
    } catch (e) {
      print('Error cargando datos JSON: $e');
      // Fallback a datos vacíos o hardcoded si falla la carga
      _webData[AppConstants.tableDiagnoses] = [];
      _webData[AppConstants.tableNOC] = [];
      _webData[AppConstants.tableNIC] = [];
    }

    // Inicializar otras tablas vacías o con datos estáticos
    _webData[AppConstants.tableUsers] = [];
    _webData[AppConstants.tableCalculationHistory] = [];
    _webData[AppConstants.tableScaleResults] = [];

    // Datos estáticos de medicamentos desde MedicalData
    _webData[AppConstants.tableMedications] = MedicalData.medications;
    _webData[AppConstants.tableVaccines] = MedicalData.vaccines;
    _webData[AppConstants.tableInsulin] = MedicalData.insulin;

    _isWebDataInitialized = true;
  }

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('SQLite not supported on Web');
    }
    if (_database != null) return _database!;
    _database = await _initDB(AppConstants.databaseName);
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const textNullable = 'TEXT';

    // Tabla de usuarios
    await db.execute('''
      CREATE TABLE ${AppConstants.tableUsers} (
        id $idType,
        name $textType,
        email $textType UNIQUE,
        password_hash $textType,
        created_at $textType
      )
    ''');

    // Tabla de diagnósticos NANDA
    await db.execute('''
      CREATE TABLE ${AppConstants.tableDiagnoses} (
        id $idType,
        code $textType,
        label $textType,
        definition $textType,
        defining_characteristics $textNullable,
        related_factors $textNullable,
        risk_population $textNullable,
        associated_conditions $textNullable
      )
    ''');

    // Tabla de resultados NOC
    await db.execute('''
      CREATE TABLE ${AppConstants.tableNOC} (
        id $idType,
        code $textType,
        name $textType,
        definition $textType,
        indicators $textNullable,
        scale $textNullable
      )
    ''');

    // Tabla de intervenciones NIC
    await db.execute('''
      CREATE TABLE ${AppConstants.tableNIC} (
        id $idType,
        code $textType,
        name $textType,
        definition $textType,
        activities $textNullable
      )
    ''');

    // Tabla de medicamentos
    await db.execute('''
      CREATE TABLE ${AppConstants.tableMedications} (
        id $idType,
        type $textType,
        name $textType,
        description $textType,
        presentation $textNullable,
        dilution $textNullable,
        administration $textNullable,
        indications $textNullable,
        contraindications $textNullable,
        adverse_reactions $textNullable
      )
    ''');

    // Tabla de vacunas
    await db.execute('''
      CREATE TABLE ${AppConstants.tableVaccines} (
        id $idType,
        name $textType,
        site $textType,
        dose $textType,
        temperature $textType,
        schedule $textNullable
      )
    ''');

    // Tabla de insulina
    await db.execute('''
      CREATE TABLE ${AppConstants.tableInsulin} (
        id $idType,
        name $textType,
        type $textType,
        onset $textType,
        peak $textType,
        duration $textType,
        administration $textNullable
      )
    ''');

    // Tabla de historial de cálculos
    await db.execute('''
      CREATE TABLE ${AppConstants.tableCalculationHistory} (
        id $idType,
        type $textType,
        input $textType,
        result $textType,
        timestamp $textType
      )
    ''');

    // Tabla de resultados de escalas
    await db.execute('''
      CREATE TABLE ${AppConstants.tableScaleResults} (
        id $idType,
        scale_type $textType,
        score INTEGER,
        interpretation $textType,
        details $textNullable,
        timestamp $textType
      )
    ''');

    // Insertar datos iniciales de ejemplo
    await _insertSampleData(db);
  }

  Future<void> _insertSampleData(Database db) async {
    // Ejemplos de diagnósticos NANDA
    await db.insert(AppConstants.tableDiagnoses, {
      'code': '00001',
      'label':
          'Desequilibrio nutricional: inferior a las necesidades corporales',
      'definition':
          'Ingesta insuficiente de nutrientes para satisfacer las necesidades metabólicas',
      'defining_characteristics':
          'Pérdida de peso, debilidad muscular, palidez de conjuntivas',
      'related_factors':
          'Incapacidad para ingerir alimentos, factores psicológicos',
      'risk_population': 'Adultos mayores, pacientes con cáncer',
      'associated_conditions': 'Trastornos gastrointestinales, depresión',
    });

    await db.insert(AppConstants.tableDiagnoses, {
      'code': '00004',
      'label': 'Riesgo de infección',
      'definition':
          'Susceptible a una invasión y multiplicación de organismos patógenos',
      'defining_characteristics': '',
      'related_factors':
          'Defensas primarias inadecuadas, procedimientos invasivos',
      'risk_population': 'Pacientes inmunocomprometidos',
      'associated_conditions': 'Diabetes mellitus, inmunosupresión',
    });

    // Ejemplos de resultados NOC
    await db.insert(AppConstants.tableNOC, {
      'code': '0300',
      'name': 'Autocuidado: actividades de la vida diaria (AVD)',
      'definition':
          'Acciones personales para realizar las tareas físicas y actividades del cuidado personal más básicas',
      'indicators': 'Come, se viste, uso del inodoro, higiene, deambulación',
      'scale': 'Gravemente comprometido (1) a No comprometido (5)',
    });

    // Ejemplos de intervenciones NIC
    await db.insert(AppConstants.tableNIC, {
      'code': '0180',
      'name': 'Manejo de la energía',
      'definition':
          'Regulación del uso de la energía para tratar o evitar la fatiga y optimizar las funciones',
      'activities':
          'Determinar la percepción de la fatiga, animar al paciente a elegir actividades, establecer períodos de descanso',
    });

    // Insertar Medicamentos desde MedicalData
    for (var med in MedicalData.medications) {
      await db.insert(AppConstants.tableMedications, med);
    }

    // Insertar Vacunas desde MedicalData
    for (var vac in MedicalData.vaccines) {
      await db.insert(AppConstants.tableVaccines, vac);
    }

    // Insulina desde MedicalData
    for (var ins in MedicalData.insulin) {
      await db.insert(AppConstants.tableInsulin, ins);
    }
  }

  // Métodos genéricos CRUD
  Future<int> insert(String table, Map<String, dynamic> row) async {
    if (kIsWeb) {
      final list = _webData[table] ?? [];
      final newRow = Map<String, dynamic>.from(row);
      newRow['id'] = (list.length + 1);
      list.add(newRow);
      return newRow['id'];
    }
    final db = await database;
    return await db.insert(table, row);
  }

  Future<List<Map<String, dynamic>>> queryAll(String table) async {
    if (kIsWeb) {
      await initWebData();
      return _webData[table] ?? [];
    }
    final db = await database;
    return await db.query(table);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    if (kIsWeb) {
      await initWebData();
      final list = _webData[table] ?? [];
      if (where != null && whereArgs != null) {
        // Implementación simple de filtrado para Web
        if (where.contains('type = ?')) {
          return list.where((item) => item['type'] == whereArgs[0]).toList();
        }
      }
      return list;
    }
    final db = await database;
    return await db.query(table, where: where, whereArgs: whereArgs);
  }

  Future<int> update(String table, Map<String, dynamic> row) async {
    if (kIsWeb) {
      await initWebData();
      // No implementado para demo web
      return 1;
    }
    final db = await database;
    final id = row['id'];
    return await db.update(table, row, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> delete(String table, int id) async {
    if (kIsWeb) {
      await initWebData();
      final list = _webData[table];
      list?.removeWhere((item) => item['id'] == id);
      return 1;
    }
    final db = await database;
    return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Map<String, dynamic>>> search(
    String table,
    String query,
  ) async {
    if (kIsWeb) {
      await initWebData();
      final list = _webData[table] ?? [];
      final q = query.toLowerCase();
      return list.where((item) {
        final name = item['name']?.toString().toLowerCase() ?? '';
        final code = item['code']?.toString().toLowerCase() ?? '';
        final label = item['label']?.toString().toLowerCase() ?? '';
        return name.contains(q) || code.contains(q) || label.contains(q);
      }).toList();
    }
    final db = await database;
    return await db.query(
      table,
      where: 'name LIKE ? OR code LIKE ? OR label LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );
  }

  Future close() async {
    if (kIsWeb) return;
    final db = await database;
    db.close();
  }
}
