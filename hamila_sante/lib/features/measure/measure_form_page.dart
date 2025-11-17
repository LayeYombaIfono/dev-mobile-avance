// TODO Implement this library.import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../core/theme/app_colors.dart';
import '../../models/health_measure.dart';
import '../../repositories/health_measure_repository.dart';

class MeasureFormPage extends StatefulWidget {
  const MeasureFormPage({super.key});

  @override
  State<MeasureFormPage> createState() => _MeasureFormPageState();
}

class _MeasureFormPageState extends State<MeasureFormPage> {
  final _formKey = GlobalKey<FormState>();
  HealthMeasureType _type = HealthMeasureType.weight;
  final _value1Ctrl = TextEditingController();
  final _value2Ctrl = TextEditingController();
  bool _fasting = false;
  bool _loading = false;

  String get _unitLabel {
    switch (_type) {
      case HealthMeasureType.weight:
        return 'kg';
      case HealthMeasureType.bloodPressure:
        return 'mmHg';
      case HealthMeasureType.glucose:
        return 'mg/dL';
      default:
        return '';
    }
  }

  @override
  void dispose() {
    _value1Ctrl.dispose();
    _value2Ctrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    setState(() => _loading = true);
    try {
      final id = const Uuid().v4();
      final measure = HealthMeasure(
        id: id,
        userId: uid,
        type: _type,
        value1: num.parse(_value1Ctrl.text.trim()),
        value2: _type == HealthMeasureType.bloodPressure && _value2Ctrl.text.trim().isNotEmpty
            ? num.parse(_value2Ctrl.text.trim())
            : null,
        measuredAt: DateTime.now(),
        fasting: _type == HealthMeasureType.glucose ? _fasting : null,
      );
      await HealthMeasureRepository.instance.addMeasure(uid, measure);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mesure enregistrée')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi santé'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<HealthMeasureType>(
                  value: _type,
                  decoration: const InputDecoration(hintText: 'Type de mesure'),
                  items: const [
                    DropdownMenuItem(value: HealthMeasureType.weight, child: Text('Poids')),
                    DropdownMenuItem(value: HealthMeasureType.bloodPressure, child: Text('Tension artérielle')),
                    DropdownMenuItem(value: HealthMeasureType.glucose, child: Text('Glycémie')),
                  ],
                  onChanged: _loading ? null : (v) => setState(() => _type = v ?? HealthMeasureType.weight),
                ),
                const SizedBox(height: 16),
                if (_type == HealthMeasureType.bloodPressure) ...[
                  Text('Systolique (mmHg)', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _value1Ctrl,
                    decoration: const InputDecoration(hintText: 'ex: 120'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
                    enabled: !_loading,
                  ),
                  const SizedBox(height: 12),
                  Text('Diastolique (mmHg)', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _value2Ctrl,
                    decoration: const InputDecoration(hintText: 'ex: 80'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
                    enabled: !_loading,
                  ),
                ] else ...[
                  Text(_type == HealthMeasureType.weight ? 'Poids' : 'Glycémie', style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 6),
                  TextFormField(
                    keyboardType: TextInputType.number,
                    controller: _value1Ctrl,
                    decoration: InputDecoration(hintText: 'Entrer la valeur en $_unitLabel'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
                    enabled: !_loading,
                  ),
                  if (_type == HealthMeasureType.glucose) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Checkbox(
                          value: _fasting,
                          onChanged: !_loading ? (v) => setState(() => _fasting = v ?? false) : null,
                        ),
                        const Text('À jeun'),
                      ],
                    ),
                  ]
                ],
                const SizedBox(height: 20),
                Text('Unité', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 6),
                Text(_unitLabel, style: theme.textTheme.titleSmall?.copyWith(color: AppColors.textSecondary)),
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _loading ? null : _save,
                    icon: const Icon(Icons.save),
                    label: _loading
                        ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                        : const Text('Enregistrer'),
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
      ),
    );
  }
}
