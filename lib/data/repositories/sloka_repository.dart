import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/sloka_model.dart';
import 'local_devotional_data.dart';

class SlokaRepository {
  final FirebaseFirestore _db;

  SlokaRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('slokas');

  Future<List<SlokaModel>> getSlokasByDeity(String deityCategory,
      {int limit = 20, DocumentSnapshot? lastDoc}) async {
    var q = _col
        .where('deityCategory', isEqualTo: deityCategory)
        .orderBy('title.en')
        .limit(limit);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    return snap.docs.map(SlokaModel.fromFirestore).toList();
  }

  Future<List<SlokaModel>> getSlokasByType(String type,
      {int limit = 20, DocumentSnapshot? lastDoc}) async {
    var q =
        _col.where('type', isEqualTo: type).orderBy('title.en').limit(limit);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    return snap.docs.map(SlokaModel.fromFirestore).toList();
  }

  Future<List<SlokaModel>> getAllSlokas({
    int limit = 20,
    DocumentSnapshot? lastDoc,
  }) async {
    var q = _col.orderBy('title.en').limit(limit);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    return snap.docs.map(SlokaModel.fromFirestore).toList();
  }

  Future<SlokaModel?> getSlokaById(String id) async {
    if (LocalDevotionalData.slokas.containsKey(id)) {
      return LocalDevotionalData.slokas[id];
    }
    try {
      final doc = await _col.doc(id).get();
      if (!doc.exists) {
        // Safe fallbacks for IDs that contain the key names
        if (id.contains('lakshmi_ashtakam')) {
          return LocalDevotionalData.slokas['stotram_lakshmi_ashtakam'];
        }
        if (id.contains('hanuman_stotram')) {
          return LocalDevotionalData.slokas['stotram_hanuman_stotram'];
        }
        if (id.contains('sahasranama_vishnu')) {
          return LocalDevotionalData.slokas['sahasranama_vishnu'];
        }
        if (id.contains('sahasranama_lalitha')) {
          return LocalDevotionalData.slokas['sahasranama_lalitha'];
        }
        if (id.contains('sahasranama_shiva')) {
          return LocalDevotionalData.slokas['sahasranama_shiva'];
        }
        if (id.contains('sahasranama_durga')) {
          return LocalDevotionalData.slokas['sahasranama_durga'];
        }
        return null;
      }
      return SlokaModel.fromFirestore(doc);
    } catch (_) {
      // Return local fallback on network errors
      if (id.contains('lakshmi_ashtakam')) {
        return LocalDevotionalData.slokas['stotram_lakshmi_ashtakam'];
      }
      if (id.contains('hanuman_stotram')) {
        return LocalDevotionalData.slokas['stotram_hanuman_stotram'];
      }
      if (id.contains('sahasranama_vishnu')) {
        return LocalDevotionalData.slokas['sahasranama_vishnu'];
      }
      if (id.contains('sahasranama_lalitha')) {
        return LocalDevotionalData.slokas['sahasranama_lalitha'];
      }
      if (id.contains('sahasranama_shiva')) {
        return LocalDevotionalData.slokas['sahasranama_shiva'];
      }
      if (id.contains('sahasranama_durga')) {
        return LocalDevotionalData.slokas['sahasranama_durga'];
      }
      rethrow;
    }
  }

  Future<List<SlokaModel>> getSlokasByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final futures = ids.map((id) => getSlokaById(id));
    final results = await Future.wait(futures);
    return results.whereType<SlokaModel>().toList();
  }

  Future<void> incrementChantCount(String slokaId) async {
    await _col.doc(slokaId).update({
      'chantCount': FieldValue.increment(1),
    });
  }
}
