import 'package:cloud_firestore/cloud_firestore.dart';

enum AgendaEventType { appointment, reminder, medication, custom }

class AgendaEvent {
  final String id;
  final String userId;
  final String title;
  final AgendaEventType type;
  final DateTime startAt;
  final DateTime? endAt;
  final bool allDay;
  final String? location;
  final String? notes;

  const AgendaEvent({
    required this.id,
    required this.userId,
    required this.title,
    this.type = AgendaEventType.custom,
    required this.startAt,
    this.endAt,
    this.allDay = false,
    this.location,
    this.notes,
  });

  AgendaEvent copyWith({
    String? title,
    AgendaEventType? type,
    DateTime? startAt,
    DateTime? endAt,
    bool? allDay,
    String? location,
    String? notes,
  }) {
    return AgendaEvent(
      id: id,
      userId: userId,
      title: title ?? this.title,
      type: type ?? this.type,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      allDay: allDay ?? this.allDay,
      location: location ?? this.location,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'type': type.name,
      'startAt': Timestamp.fromDate(startAt),
      'endAt': endAt != null ? Timestamp.fromDate(endAt!) : null,
      'allDay': allDay,
      'location': location,
      'notes': notes,
    };
  }

  factory AgendaEvent.fromMap(Map<String, dynamic> map) {
    return AgendaEvent(
      id: map['id'] as String,
      userId: map['userId'] as String,
      title: map['title'] as String,
      type: AgendaEventType.values.firstWhere(
        (t) => t.name == (map['type'] as String? ?? 'custom'),
        orElse: () => AgendaEventType.custom,
      ),
      startAt: (map['startAt'] as Timestamp).toDate(),
      endAt: (map['endAt'] as Timestamp?)?.toDate(),
      allDay: (map['allDay'] as bool?) ?? false,
      location: map['location'] as String?,
      notes: map['notes'] as String?,
    );
  }
}

