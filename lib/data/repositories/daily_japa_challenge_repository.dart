import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/daily_japa_challenge_model.dart';

class DailyJapaChallengeRepository {
  final FirebaseFirestore _db;

  DailyJapaChallengeRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('daily_japa_challenges');

  Future<DailyJapaChallengeModel?> getDailyChallenge({DateTime? date}) async {
    final targetDate = date ?? DateTime.now();
    final startOfDay =
        DateTime(targetDate.year, targetDate.month, targetDate.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    // Try to find a challenge explicitly set for today
    final snap = await _col
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('date', isLessThan: Timestamp.fromDate(endOfDay))
        .limit(1)
        .get();

    if (snap.docs.isNotEmpty) {
      return DailyJapaChallengeModel.fromFirestore(snap.docs.first);
    }

    // Fallback: get the first/latest challenge
    final fallbackSnap = await _col.limit(1).get();
    if (fallbackSnap.docs.isNotEmpty) {
      return DailyJapaChallengeModel.fromFirestore(fallbackSnap.docs.first);
    }
    return null;
  }
}
