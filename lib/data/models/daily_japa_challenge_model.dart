import 'package:cloud_firestore/cloud_firestore.dart';

class DailyJapaChallengeModel {
  final String id;
  final String mantraName;
  final int targetChants;
  final DateTime? date;

  const DailyJapaChallengeModel({
    required this.id,
    required this.mantraName,
    required this.targetChants,
    this.date,
  });

  factory DailyJapaChallengeModel.fromMap(Map<String, dynamic> map, String id) {
    return DailyJapaChallengeModel(
      id: id,
      mantraName: map['mantraName'] ?? '',
      targetChants: map['targetChants'] ?? 0,
      date: (map['date'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'mantraName': mantraName,
      'targetChants': targetChants,
      if (date != null) 'date': Timestamp.fromDate(date!),
    };
  }

  factory DailyJapaChallengeModel.fromFirestore(DocumentSnapshot doc) {
    return DailyJapaChallengeModel.fromMap(
        doc.data() as Map<String, dynamic>, doc.id);
  }
}
