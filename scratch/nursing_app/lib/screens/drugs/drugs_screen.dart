import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../database/database_helper.dart';
import '../../utils/constants.dart';
import '../../data/medical_data.dart';

class DrugsScreen extends StatelessWidget {
  const DrugsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Fármacos'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Medicamentos', icon: Icon(Icons.medication)),
              Tab(text: 'Vacunas', icon: Icon(Icons.vaccines)),
              Tab(text: 'Insulina', icon: Icon(Icons.water_drop)),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            MedicationsTab(),
            VaccinesTab(),
            InsulinTab(),
          ],
        ),
      ),
    );
  }
}

class MedicationsTab extends StatefulWidget {
  const MedicationsTab({super.key});

  @override
  State<MedicationsTab> createState() => _MedicationsTabState();
}

class _MedicationsTabState extends State<MedicationsTab> {
  late List<Map<String, dynamic>> _medications;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMedications();
  }

  Future<void> _loadMedications() async {
    setState(() => _isLoading = true);
    // Usar datos estáticos directamente
    await Future.delayed(const Duration(milliseconds: 100)); // Simular carga
    setState(() {
      _medications = List<Map<String, dynamic>>.from(
          MedicalData.medications.map((med) => Map<String, dynamic>.from(med)));
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Group medications by type
    final grouped = <String, List<Map<String, dynamic>>>{};
    for (var med in _medications) {
      final type = med['type'] ?? 'Otros';
      if (!grouped.containsKey(type)) grouped[type] = [];
      grouped[type]!.add(med);
    }

    // Sort types to match AppConstants order or alphabetical
    final sortedKeys = grouped.keys.toList()..sort((a, b) => a.compareTo(b));

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sortedKeys.length,
      itemBuilder: (context, index) {
        final type = sortedKeys[index];
        final meds = grouped[type]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                type,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
            ),
            ...meds.map((med) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: const Icon(Icons.medication,
                        color: AppTheme.primaryColor),
                    title: Text(
                      med['name'] ?? '',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (med['presentation'] != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'Presentación: ${med['presentation']}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          med['description'] ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(med['name'] ?? ''),
                          content: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _DetailRow('Tipo:', med['type'] ?? ''),
                                _DetailRow('Presentación:',
                                    med['presentation'] ?? 'No registrada'),
                                _DetailRow(
                                    'Descripción:', med['description'] ?? ''),
                                _DetailRow('Dilución:', med['dilution'] ?? ''),
                                _DetailRow('Vía:', med['administration'] ?? ''),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cerrar'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                )),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}

class VaccinesTab extends StatefulWidget {
  const VaccinesTab({super.key});

  @override
  State<VaccinesTab> createState() => _VaccinesTabState();
}

class _VaccinesTabState extends State<VaccinesTab> {
  late List<Map<String, dynamic>> _vaccines;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadVaccines();
  }

  Future<void> _loadVaccines() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 100));
    setState(() {
      _vaccines = List<Map<String, dynamic>>.from(
          MedicalData.vaccines.map((vac) => Map<String, dynamic>.from(vac)));
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _vaccines.length,
      itemBuilder: (context, index) {
        final vaccine = _vaccines[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  vaccine['name'] ?? '',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                _DetailRow('Sitio:', vaccine['site'] ?? ''),
                _DetailRow('Dosis:', vaccine['dose'] ?? ''),
                _DetailRow('Temperatura:', vaccine['temperature'] ?? ''),
                if (vaccine['schedule'] != null &&
                    vaccine['schedule'].isNotEmpty)
                  _DetailRow('Esquema:', vaccine['schedule'] ?? ''),
              ],
            ),
          ),
        );
      },
    );
  }
}

class InsulinTab extends StatefulWidget {
  const InsulinTab({super.key});

  @override
  State<InsulinTab> createState() => _InsulinTabState();
}

class _InsulinTabState extends State<InsulinTab> {
  late List<Map<String, dynamic>> _insulin;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInsulin();
  }

  Future<void> _loadInsulin() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 100));
    setState(() {
      _insulin = List<Map<String, dynamic>>.from(
          MedicalData.insulin.map((ins) => Map<String, dynamic>.from(ins)));
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _insulin.length,
      itemBuilder: (context, index) {
        final ins = _insulin[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ins['name'] ?? '',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  ins['type'] ?? '',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.secondaryColor,
                      ),
                ),
                if (ins['image'] != null) ...[
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      ins['image'],
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ],
                const Divider(height: 24),
                _DetailRow('Inicio:', ins['onset'] ?? ''),
                _DetailRow('Pico:', ins['peak'] ?? ''),
                _DetailRow('Duración:', ins['duration'] ?? ''),
                if (ins['administration'] != null &&
                    ins['administration'].isNotEmpty)
                  _DetailRow('Vía:', ins['administration'] ?? ''),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
