import 'package:cloud_firestore/cloud_firestore.dart';

class GlucoseEntry {
  final String id;
  final String userId;
  final double valueMgDl; // mg/dL
  final DateTime measuredAt;
  final bool fasting; // à jeun ?
  final String? note;

  const GlucoseEntry({
    required this.id,
    required this.userId,
    required this.valueMgDl,
    required this.measuredAt,
    this.fasting = false,
    this.note,
  });

  GlucoseEntry copyWith({
    double? valueMgDl,
    DateTime? measuredAt,
    bool? fasting,
    String? note,
  }) {
    return GlucoseEntry(
      id: id,
      userId: userId,
      valueMgDl: valueMgDl ?? this.valueMgDl,
      measuredAt: measuredAt ?? this.measuredAt,
      fasting: fasting ?? this.fasting,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'valueMgDl': valueMgDl,
      'measuredAt': Timestamp.fromDate(measuredAt),
      'fasting': fasting,
      'note': note,
    };
  }

  factory GlucoseEntry.fromMap(Map<String, dynamic> map) {
    return GlucoseEntry(
      id: map['id'] as String,
      userId: map['userId'] as String,
      valueMgDl: (map['valueMgDl'] as num).toDouble(),
      measuredAt: (map['measuredAt'] as Timestamp).toDate(),
      fasting: (map['fasting'] as bool?) ?? false,
      note: map['note'] as String?,
    );
  }
}
