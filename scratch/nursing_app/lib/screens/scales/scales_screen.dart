import 'package:flutter/material.dart';
import '../../widgets/custom_card.dart';
import '../../theme/app_theme.dart';
import '../../services/scales_service.dart';
import 'icu/rass_scale_screen.dart';
import 'icu/vas_scale_screen.dart';
import 'icu/borg_scale_screen.dart';
import 'pediatric/apgar_scale_screen.dart';
import 'pediatric/flacc_scale_screen.dart';
import 'pediatric/denver_scale_screen.dart';
import 'pediatric/capurro_scale_screen.dart';
import 'obstetric/bishop_scale_screen.dart';
import 'obstetric/biophysical_scale_screen.dart';
import 'obstetric/eps_scale_screen.dart';

class ScalesScreen extends StatelessWidget {
  const ScalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escalas de Valoración'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Cuidados Intensivos',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          _ScaleCard(
            title: 'Escala de Coma de Glasgow',
            subtitle: 'Evaluación del nivel de consciencia',
            icon: Icons.visibility,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GlasgowScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala RASS',
            subtitle: 'Agitación y sedación',
            icon: Icons.accessibility_new,
            color: AppTheme.accentColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const RassScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala Visual Analógica (VAS)',
            subtitle: 'Valoración del dolor',
            icon: Icons.healing,
            color: AppTheme.warningColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const VasScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala de Borg',
            subtitle: 'Percepción del esfuerzo',
            icon: Icons.fitness_center,
            color: AppTheme.successColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BorgScaleScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Enfermería Pediátrica',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          _ScaleCard(
            title: 'Evaluación de Apgar',
            subtitle: 'Estado del recién nacido',
            icon: Icons.child_care,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ApgarScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala FLACC',
            subtitle: 'Dolor en niños',
            icon: Icons.face,
            color: AppTheme.accentColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FlaccScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Desarrollo de Denver',
            subtitle: 'Evaluación del desarrollo',
            icon: Icons.psychology,
            color: AppTheme.warningColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DenverScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala de Capurro',
            subtitle: 'Edad gestacional',
            icon: Icons.baby_changing_station,
            color: AppTheme.successColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CapurroScaleScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Enfermería Obstétrica',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          _ScaleCard(
            title: 'Escala de Bishop',
            subtitle: 'Maduración cervical',
            icon: Icons.pregnant_woman,
            color: AppTheme.primaryColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BishopScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Perfil Biofísico',
            subtitle: 'Evaluación fetal',
            icon: Icons.monitor_heart,
            color: AppTheme.accentColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BiophysicalScaleScreen(),
                ),
              );
            },
          ),
          _ScaleCard(
            title: 'Escala de Evaluación de Parto (EPS)',
            subtitle: 'Progreso del parto',
            icon: Icons.local_hospital,
            color: AppTheme.warningColor,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EpsScaleScreen(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Ver resultados guardados
        },
        child: const Icon(Icons.bookmark),
      ),
    );
  }
}

class _ScaleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ScaleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryColor,
                      ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

// Ejemplo completo de una escala: Glasgow
class GlasgowScaleScreen extends StatefulWidget {
  const GlasgowScaleScreen({super.key});

  @override
  State<GlasgowScaleScreen> createState() => _GlasgowScaleScreenState();
}

class _GlasgowScaleScreenState extends State<GlasgowScaleScreen> {
  final _service = ScalesService();
  int _eyeOpening = 4;
  int _verbalResponse = 5;
  int _motorResponse = 6;
  Map<String, dynamic>? _result;

  void _calculate() {
    final result = _service.calculateGlasgow(
      eyeOpening: _eyeOpening,
      verbalResponse: _verbalResponse,
      motorResponse: _motorResponse,
    );

    setState(() => _result = result);

    // Guardar resultado
    _service.saveResult(
      scaleType: 'glasgow',
      score: result['score'],
      interpretation: result['interpretation'],
      details: result['details'],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escala de Coma de Glasgow'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Apertura Ocular',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ...{
                      4: 'Espontánea',
                      3: 'A la voz',
                      2: 'Al dolor',
                      1: 'Ninguna',
                    }.entries.map((entry) {
                      return RadioListTile<int>(
                        title: Text('${entry.key} - ${entry.value}'),
                        value: entry.key,
                        groupValue: _eyeOpening,
                        onChanged: (value) {
                          setState(() => _eyeOpening = value!);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppTheme.accentColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Respuesta Verbal',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ...{
                      5: 'Orientado',
                      4: 'Confuso',
                      3: 'Palabras inapropiadas',
                      2: 'Sonidos incomprensibles',
                      1: 'Ninguna',
                    }.entries.map((entry) {
                      return RadioListTile<int>(
                        title: Text('${entry.key} - ${entry.value}'),
                        value: entry.key,
                        groupValue: _verbalResponse,
                        onChanged: (value) {
                          setState(() => _verbalResponse = value!);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppTheme.successColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Respuesta Motora',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    ...{
                      6: 'Obedece órdenes',
                      5: 'Localiza dolor',
                      4: 'Retira al dolor',
                      3: 'Flexión anormal',
                      2: 'Extensión anormal',
                      1: 'Ninguna',
                    }.entries.map((entry) {
                      return RadioListTile<int>(
                        title: Text('${entry.key} - ${entry.value}'),
                        value: entry.key,
                        groupValue: _motorResponse,
                        onChanged: (value) {
                          setState(() => _motorResponse = value!);
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular Puntaje'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 24),
              Card(
                color: AppTheme.successColor.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppTheme.successColor,
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Puntaje Total',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${_result!['score']}/15',
                        style:
                            Theme.of(context).textTheme.displayLarge?.copyWith(
                                  color: AppTheme.secondaryColor,
                                ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _result!['interpretation'],
                        style: Theme.of(context).textTheme.titleMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
