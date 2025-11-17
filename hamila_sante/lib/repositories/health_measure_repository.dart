import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/health_measure.dart';

class HealthMeasureRepository {
  HealthMeasureRepository._();
  static final HealthMeasureRepository instance = HealthMeasureRepository._();

  final _db = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _col(String userId) =>
      _db.collection('users').doc(userId).collection('measures');

  Future<void> addMeasure(String userId, HealthMeasure measure) async {
    await _col(userId).doc(measure.id).set(measure.toMap());
  }

  Stream<List<HealthMeasure>> watchMeasures(String userId, {int limit = 20}) {
    return _col(userId)
        .orderBy('measuredAt', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs
            .map((d) => HealthMeasure.fromMap(d.data()))
            .toList(growable: false));
  }

  Future<HealthMeasure?> getLastOfType(String userId, HealthMeasureType type) async {
    final q = await _col(userId)
        .where('type', isEqualTo: type.name)
        .orderBy('measuredAt', descending: true)
        .limit(1)
        .get();
    if (q.docs.isEmpty) return null;
    return HealthMeasure.fromMap(q.docs.first.data());
  }
}
