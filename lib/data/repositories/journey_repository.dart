import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/journey_model.dart';

class JourneyRepository {
  final FirebaseFirestore _db;

  JourneyRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('journeys');

  Future<List<JourneyModel>> getJourneys() async {
    final snap = await _col.get();
    return snap.docs.map(JourneyModel.fromFirestore).toList();
  }
}
