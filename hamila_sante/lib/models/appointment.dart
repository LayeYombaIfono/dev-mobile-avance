import 'package:cloud_firestore/cloud_firestore.dart';

enum AppointmentType { prenatal, postnatal, ultrasound, lab, vaccination, other }

class Appointment {
  final String id;
  final String userId;
  final String title;
  final AppointmentType type;
  final DateTime scheduledAt;
  final String? location;
  final String? notes;
  final bool done;

  const Appointment({
    required this.id,
    required this.userId,
    required this.title,
    required this.type,
    required this.scheduledAt,
    this.location,
    this.notes,
    this.done = false,
  });

  Appointment copyWith({
    String? title,
    AppointmentType? type,
    DateTime? scheduledAt,
    String? location,
    String? notes,
    bool? done,
  }) {
    return Appointment(
      id: id,
      userId: userId,
      title: title ?? this.title,
      type: type ?? this.type,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      location: location ?? this.location,
      notes: notes ?? this.notes,
      done: done ?? this.done,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'type': type.name,
      'scheduledAt': Timestamp.fromDate(scheduledAt),
      'location': location,
      'notes': notes,
      'done': done,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'] as String,
      userId: map['userId'] as String,
      title: map['title'] as String,
      type: AppointmentType.values.firstWhere(
        (t) => t.name == (map['type'] as String? ?? 'other'),
        orElse: () => AppointmentType.other,
      ),
      scheduledAt: (map['scheduledAt'] as Timestamp).toDate(),
      location: map['location'] as String?,
      notes: map['notes'] as String?,
      done: (map['done'] as bool?) ?? false,
    );
  }
}
