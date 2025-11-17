import 'package:cloud_firestore/cloud_firestore.dart';

class WeightEntry {
  final String id;
  final String userId;
  final double valueKg;
  final DateTime measuredAt;
  final String? note;

  const WeightEntry({
    required this.id,
    required this.userId,
    required this.valueKg,
    required this.measuredAt,
    this.note,
  });

  WeightEntry copyWith({
    double? valueKg,
    DateTime? measuredAt,
    String? note,
  }) {
    return WeightEntry(
      id: id,
      userId: userId,
      valueKg: valueKg ?? this.valueKg,
      measuredAt: measuredAt ?? this.measuredAt,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'valueKg': valueKg,
      'measuredAt': Timestamp.fromDate(measuredAt),
      'note': note,
    };
  }

  factory WeightEntry.fromMap(Map<String, dynamic> map) {
    return WeightEntry(
      id: map['id'] as String,
      userId: map['userId'] as String,
      valueKg: (map['valueKg'] as num).toDouble(),
      measuredAt: (map['measuredAt'] as Timestamp).toDate(),
      note: map['note'] as String?,
    );
  }
}
