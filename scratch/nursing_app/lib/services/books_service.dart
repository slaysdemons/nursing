import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/nanda_model.dart';
import '../models/noc_model.dart';
import '../models/nic_model.dart';

class BooksService {
  Future<List<NandaDiagnosis>> getNandaDiagnoses() async {
    try {
      final String response = await rootBundle.loadString('assets/data/nanda.json');
      final List<dynamic> data = json.decode(response);
      return data.map((json) => NandaDiagnosis.fromJson(json)).toList();
    } catch (e) {
      print('Error loading NANDA data: $e');
      return [];
    }
  }

  Future<List<NocResult>> getNocResults() async {
    try {
      final String response = await rootBundle.loadString('assets/data/noc.json');
      final List<dynamic> data = json.decode(response);
      return data.map((json) => NocResult.fromJson(json)).toList();
    } catch (e) {
      print('Error loading NOC data: $e');
      return [];
    }
  }

  Future<List<NicIntervention>> getNicInterventions() async {
    try {
      final String response = await rootBundle.loadString('assets/data/nic.json');
      final List<dynamic> data = json.decode(response);
      return data.map((json) => NicIntervention.fromJson(json)).toList();
    } catch (e) {
      print('Error loading NIC data: $e');
      return [];
    }
  }
}
