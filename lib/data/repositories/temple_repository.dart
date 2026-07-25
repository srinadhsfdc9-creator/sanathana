import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/temple_model.dart';

class TempleRepository {
  final FirebaseFirestore _db;

  TempleRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('temples');

  bool _isValidTempleId(String id) {
    // Valid temple IDs must contain a two-digit index (e.g. _01_ or _51_) to match the current JSON schema
    return RegExp(r'_\d{2}_').hasMatch(id);
  }

  Future<List<TempleModel>> getTemplesByNetwork(String network,
      {int limit = 20, DocumentSnapshot? lastDoc}) async {
    // Fetch a larger batch to account for filtered out duplicates
    var q = _col
        .where('network', isEqualTo: network)
        .orderBy(FieldPath.documentId)
        .limit(limit * 2);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    
    final list = snap.docs
        .map(TempleModel.fromFirestore)
        .where((t) => _isValidTempleId(t.id))
        .take(limit)
        .toList();
        
    list.sort((a, b) {
      final ai = a.networkIndex ?? 999;
      final bi = b.networkIndex ?? 999;
      return ai.compareTo(bi);
    });
    return list;
  }

  Future<List<TempleModel>> getTemplesByDeity(String deityCategory,
      {int limit = 20, DocumentSnapshot? lastDoc}) async {
    var q = _col
        .where('deityCategory', isEqualTo: deityCategory)
        .orderBy('name.en')
        .limit(limit * 2);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    return snap.docs
        .map(TempleModel.fromFirestore)
        .where((t) => _isValidTempleId(t.id))
        .take(limit)
        .toList();
  }

  Future<List<TempleModel>> getAllTemples({
    int limit = 20,
    DocumentSnapshot? lastDoc,
  }) async {
    var q = _col.orderBy('name.en').limit(limit * 2);
    if (lastDoc != null) q = q.startAfterDocument(lastDoc);
    final snap = await q.get();
    return snap.docs
        .map(TempleModel.fromFirestore)
        .where((t) => _isValidTempleId(t.id))
        .take(limit)
        .toList();
  }

  Future<TempleModel?> getTempleById(String id) async {
    if (!_isValidTempleId(id)) return null;
    final doc = await _col.doc(id).get();
    if (!doc.exists) return null;
    return TempleModel.fromFirestore(doc);
  }

  Future<List<TempleModel>> getNearbyTemples(
      double lat, double lng, double radiusKm) async {
    final latDelta = radiusKm / 111.0;
    final lngDelta = radiusKm / (111.0 * 0.8);
    final snap = await _col
        .where('location.lat', isGreaterThan: lat - latDelta)
        .where('location.lat', isLessThan: lat + latDelta)
        .limit(100)
        .get();
    return snap.docs
        .map(TempleModel.fromFirestore)
        .where((t) => _isValidTempleId(t.id) &&
            t.location.lng >= lng - lngDelta &&
            t.location.lng <= lng + lngDelta)
        .toList();
  }

  Stream<List<TempleModel>> watchTemplesByNetwork(String network) {
    return _col
        .where('network', isEqualTo: network)
        .orderBy('networkIndex')
        .snapshots()
        .map((s) => s.docs
            .map(TempleModel.fromFirestore)
            .where((t) => _isValidTempleId(t.id))
            .toList());
  }
}
