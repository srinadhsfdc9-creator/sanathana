import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/mantra_model.dart';

class MantraRepository {
  final FirebaseFirestore _db;

  MantraRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('mantras');

  Future<List<MantraModel>> getAllMantras() async {
    final snap = await _col.orderBy('title.en').get();
    return snap.docs.map(MantraModel.fromFirestore).toList();
  }

  Future<MantraModel?> getMantraById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return MantraModel.fromFirestore(doc);
  }
}
