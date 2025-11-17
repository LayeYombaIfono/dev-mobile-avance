// TODO Implement this library.import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../repositories/health_measure_repository.dart';
import '../../models/health_measure.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  HealthMeasure? _lastWeight;
  HealthMeasure? _lastBp;
  HealthMeasure? _lastGlucose;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLasts();
  }

  Future<void> _loadLasts() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    final repo = HealthMeasureRepository.instance;
    final w = await repo.getLastOfType(uid, HealthMeasureType.weight);
    final bp = await repo.getLastOfType(uid, HealthMeasureType.bloodPressure);
    final g = await repo.getLastOfType(uid, HealthMeasureType.glucose);
    if (!mounted) return;
    setState(() {
      _lastWeight = w;
      _lastBp = bp;
      _lastGlucose = g;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      color: AppColors.card,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Bonjour', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 6),
                            Text('Bienvenue dans votre suivi', style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(child: _MeasureCard(title: 'Poids', value: _lastWeight != null ? '${_lastWeight!.value1} kg' : '--')),
                        const SizedBox(width: 8),
                        Expanded(child: _MeasureCard(title: 'Tension', value: _lastBp != null ? '${_lastBp!.value1.toInt()}/${(_lastBp!.value2 ?? 0).toInt()} mmHg' : '--')),
                        const SizedBox(width: 8),
                        Expanded(child: _MeasureCard(title: 'Glycémie', value: _lastGlucose != null ? '${_lastGlucose!.value1} mg/dL' : '--')),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.of(context).pushNamed('/measure').then((_) => _loadLasts()),
                        icon: const Icon(Icons.add),
                        label: const Text('Ajouter une mesure'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _MeasureCard extends StatelessWidget {
  final String title;
  final String value;
  const _MeasureCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
            const SizedBox(height: 6),
            Text(value, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
