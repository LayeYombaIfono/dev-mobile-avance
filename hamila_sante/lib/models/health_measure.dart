import 'package:cloud_firestore/cloud_firestore.dart';

enum HealthMeasureType { weight, bloodPressure, glucose, temperature, heartRate, spo2, custom }

class HealthMeasure {
  final String id;
  final String userId;
  final HealthMeasureType type;
  final num value1; // kg, mmHg, mg/dL, °C, bpm, %
  final num? value2; // diastolic for BP, otherwise null
  final DateTime measuredAt;
  final bool? fasting; // for glucose
  final String? note;

  const HealthMeasure({
    required this.id,
    required this.userId,
    required this.type,
    required this.value1,
    this.value2,
    required this.measuredAt,
    this.fasting,
    this.note,
  });

  HealthMeasure copyWith({
    HealthMeasureType? type,
    num? value1,
    num? value2,
    DateTime? measuredAt,
    bool? fasting,
    String? note,
  }) {
    return HealthMeasure(
      id: id,
      userId: userId,
      type: type ?? this.type,
      value1: value1 ?? this.value1,
      value2: value2 ?? this.value2,
      measuredAt: measuredAt ?? this.measuredAt,
      fasting: fasting ?? this.fasting,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type.name,
      'value1': value1,
      'value2': value2,
      'measuredAt': Timestamp.fromDate(measuredAt),
      'fasting': fasting,
      'note': note,
    };
  }

  factory HealthMeasure.fromMap(Map<String, dynamic> map) {
    return HealthMeasure(
      id: map['id'] as String,
      userId: map['userId'] as String,
      type: HealthMeasureType.values.firstWhere(
        (t) => t.name == (map['type'] as String? ?? 'custom'),
        orElse: () => HealthMeasureType.custom,
      ),
      value1: map['value1'] as num,
      value2: map['value2'] as num?,
      measuredAt: (map['measuredAt'] as Timestamp).toDate(),
      fasting: map['fasting'] as bool?,
      note: map['note'] as String?,
    );
  }
}

