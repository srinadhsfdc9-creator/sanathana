import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserRepository {
  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  UserRepository({FirebaseFirestore? db, FirebaseAuth? auth})
      : _db = db ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  DocumentReference get _userDoc => _db.collection('users').doc(currentUserId);

  Future<void> createOrUpdateUser({
    required String displayName,
    String? photoUrl,
    String preferredLanguage = 'en',
  }) async {
    final uid = currentUserId;
    if (uid == null) return;
    await _db.collection('users').doc(uid).set({
      'displayName': displayName,
      'photoUrl': photoUrl,
      'preferredLanguage': preferredLanguage,
      'createdAt': FieldValue.serverTimestamp(),
      'isPremium': false,
      'notificationsEnabled': true,
      'dailySlokaEnabled': true,
      'dailySlokaTime': '07:00',
    }, SetOptions(merge: true));
  }

  Future<Map<String, dynamic>?> getUserData() async {
    if (currentUserId == null) return null;
    final doc = await _userDoc.get();
    return doc.data() as Map<String, dynamic>?;
  }

  Future<void> addFavouriteTemple(String templeId) async {
    await _userDoc.update({
      'favouriteTemples': FieldValue.arrayUnion([templeId]),
    });
  }

  Future<void> removeFavouriteTemple(String templeId) async {
    await _userDoc.update({
      'favouriteTemples': FieldValue.arrayRemove([templeId]),
    });
  }

  Future<void> addFavouriteSloka(String slokaId) async {
    await _userDoc.update({
      'favouriteSlokas': FieldValue.arrayUnion([slokaId]),
      'savedSlokas': FieldValue.arrayUnion([slokaId]),
    });
  }

  Future<void> removeFavouriteSloka(String slokaId) async {
    await _userDoc.update({
      'favouriteSlokas': FieldValue.arrayRemove([slokaId]),
    });
  }

  Future<void> addRecentlyViewed(String type, String id) async {
    await _userDoc.update({
      'recentlyViewed': FieldValue.arrayUnion([
        {'type': type, 'id': id, 'timestamp': Timestamp.now()}
      ]),
    });
  }

  Future<void> updateLanguage(String langCode) async {
    await _userDoc.update({'preferredLanguage': langCode});
  }

  Future<void> updateNotificationSettings({
    bool? enabled,
    bool? dailySloka,
    String? dailySlokaTime,
  }) async {
    final update = <String, dynamic>{};
    if (enabled != null) update['notificationsEnabled'] = enabled;
    if (dailySloka != null) update['dailySlokaEnabled'] = dailySloka;
    if (dailySlokaTime != null) update['dailySlokaTime'] = dailySlokaTime;
    if (update.isNotEmpty) await _userDoc.update(update);
  }

  Stream<DocumentSnapshot> watchUser() => _userDoc.snapshots();
}
