import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/daily_gita_wisdom_model.dart';

class DailyGitaWisdomRepository {
  final FirebaseFirestore _db;

  DailyGitaWisdomRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('daily_gita_wisdom');

  int _getDayOfYear(DateTime date) {
    final diff = date.difference(DateTime(date.year, 1, 1));
    final day = diff.inDays + 1;
    return day > 365 ? 365 : day;
  }

  Future<DailyGitaWisdomModel?> getDailyWisdom({DateTime? date}) async {
    final targetDate = date ?? DateTime.now();
    final day = _getDayOfYear(targetDate);

    // Query wisdom for the day of the year
    final snap = await _col.where('day', isEqualTo: day).limit(1).get();

    if (snap.docs.isNotEmpty) {
      return DailyGitaWisdomModel.fromFirestore(snap.docs.first);
    }

    // Fallback: try querying by explicit date if any exist
    final startOfDay =
        DateTime(targetDate.year, targetDate.month, targetDate.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    final dateSnap = await _col
        .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
        .where('date', isLessThan: Timestamp.fromDate(endOfDay))
        .limit(1)
        .get();

    if (dateSnap.docs.isNotEmpty) {
      return DailyGitaWisdomModel.fromFirestore(dateSnap.docs.first);
    }

    // Fallback 2: get the first wisdom entry
    final fallbackSnap = await _col.limit(1).get();
    if (fallbackSnap.docs.isNotEmpty) {
      return DailyGitaWisdomModel.fromFirestore(fallbackSnap.docs.first);
    }
    return null;
  }
}
