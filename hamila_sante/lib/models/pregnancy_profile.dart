import 'package:cloud_firestore/cloud_firestore.dart';

class PregnancyProfile {
  final String id;
  final String userId;
  final DateTime? lastMenstrualPeriod; // LMP
  final DateTime? dueDate; // DPA
  final int? weeks; // âge gestationnel en semaines si calculé
  final int? gravida; // grossesses totales
  final int? para; // naissances viables
  final String? bloodType; // ex: O+, A-
  final List<String> allergies; // ex: médicaments, aliments
  final List<String> riskFactors; // ex: HTA, diabète
  final DateTime createdAt;
  final DateTime updatedAt;

  const PregnancyProfile({
    required this.id,
    required this.userId,
    this.lastMenstrualPeriod,
    this.dueDate,
    this.weeks,
    this.gravida,
    this.para,
    this.bloodType,
    this.allergies = const [],
    this.riskFactors = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  PregnancyProfile copyWith({
    DateTime? lastMenstrualPeriod,
    DateTime? dueDate,
    int? weeks,
    int? gravida,
    int? para,
    String? bloodType,
    List<String>? allergies,
    List<String>? riskFactors,
    DateTime? updatedAt,
  }) {
    return PregnancyProfile(
      id: id,
      userId: userId,
      lastMenstrualPeriod: lastMenstrualPeriod ?? this.lastMenstrualPeriod,
      dueDate: dueDate ?? this.dueDate,
      weeks: weeks ?? this.weeks,
      gravida: gravida ?? this.gravida,
      para: para ?? this.para,
      bloodType: bloodType ?? this.bloodType,
      allergies: allergies ?? this.allergies,
      riskFactors: riskFactors ?? this.riskFactors,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'lastMenstrualPeriod': lastMenstrualPeriod != null
          ? Timestamp.fromDate(lastMenstrualPeriod!)
          : null,
      'dueDate': dueDate != null ? Timestamp.fromDate(dueDate!) : null,
      'weeks': weeks,
      'gravida': gravida,
      'para': para,
      'bloodType': bloodType,
      'allergies': allergies,
      'riskFactors': riskFactors,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  factory PregnancyProfile.fromMap(Map<String, dynamic> map) {
    return PregnancyProfile(
      id: map['id'] as String,
      userId: map['userId'] as String,
      lastMenstrualPeriod:
          (map['lastMenstrualPeriod'] as Timestamp?)?.toDate(),
      dueDate: (map['dueDate'] as Timestamp?)?.toDate(),
      weeks: (map['weeks'] as num?)?.toInt(),
      gravida: (map['gravida'] as num?)?.toInt(),
      para: (map['para'] as num?)?.toInt(),
      bloodType: map['bloodType'] as String?,
      allergies: (map['allergies'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      riskFactors: (map['riskFactors'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}

