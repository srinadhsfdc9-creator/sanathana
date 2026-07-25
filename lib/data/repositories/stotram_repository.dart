import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/stotram_model.dart';

class StotramRepository {
  final FirebaseFirestore _db;

  StotramRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('stotrams');

  Future<List<StotramModel>> getAllStotrams() async {
    final snap = await _col.orderBy('title.en').get();
    return snap.docs.map(StotramModel.fromFirestore).toList();
  }

  Future<StotramModel?> getStotramById(String id) async {
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return StotramModel.fromFirestore(doc);
  }
}
