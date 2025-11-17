import 'package:cloud_firestore/cloud_firestore.dart';

class BloodPressureEntry {
  final String id;
  final String userId;
  final int systolic; // mmHg
  final int diastolic; // mmHg
  final int? heartRate; // bpm
  final DateTime measuredAt;
  final String? note;

  const BloodPressureEntry({
    required this.id,
    required this.userId,
    required this.systolic,
    required this.diastolic,
    this.heartRate,
    required this.measuredAt,
    this.note,
  });

  BloodPressureEntry copyWith({
    int? systolic,
    int? diastolic,
    int? heartRate,
    DateTime? measuredAt,
    String? note,
  }) {
    return BloodPressureEntry(
      id: id,
      userId: userId,
      systolic: systolic ?? this.systolic,
      diastolic: diastolic ?? this.diastolic,
      heartRate: heartRate ?? this.heartRate,
      measuredAt: measuredAt ?? this.measuredAt,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'systolic': systolic,
      'diastolic': diastolic,
      'heartRate': heartRate,
      'measuredAt': Timestamp.fromDate(measuredAt),
      'note': note,
    };
  }

  factory BloodPressureEntry.fromMap(Map<String, dynamic> map) {
    return BloodPressureEntry(
      id: map['id'] as String,
      userId: map['userId'] as String,
      systolic: (map['systolic'] as num).toInt(),
      diastolic: (map['diastolic'] as num).toInt(),
      heartRate: (map['heartRate'] as num?)?.toInt(),
      measuredAt: (map['measuredAt'] as Timestamp).toDate(),
      note: map['note'] as String?,
    );
  }
}
