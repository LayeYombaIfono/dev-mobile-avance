import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/agenda_event.dart';

class AgendaRepository {
  AgendaRepository._();
  static final AgendaRepository instance = AgendaRepository._();

  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _col(String userId) =>
      _db.collection('users').doc(userId).collection('agenda');

  Future<void> addEvent(String userId, AgendaEvent event) async {
    await _col(userId).doc(event.id).set(event.toMap());
  }

  Stream<List<AgendaEvent>> watchEventsForDay(String userId, DateTime day) {
    final start = DateTime(day.year, day.month, day.day);
    final end = start.add(const Duration(days: 1));
    return _col(userId)
        .where('startAt', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
        .where('startAt', isLessThan: Timestamp.fromDate(end))
        .orderBy('startAt')
        .snapshots()
        .map((s) => s.docs.map((d) => AgendaEvent.fromMap(d.data())).toList());
  }
}
