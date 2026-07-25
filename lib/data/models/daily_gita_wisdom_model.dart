import 'package:cloud_firestore/cloud_firestore.dart';

class DailyGitaWisdomModel {
  final String id;
  final String source;
  final Map<String, String> translation;
  final String? slokaId;
  final String? audioUrl;
  final DateTime? date;
  final String sanskrit;
  final String theme;
  final int? day;

  const DailyGitaWisdomModel({
    required this.id,
    required this.source,
    required this.translation,
    this.slokaId,
    this.audioUrl,
    this.date,
    required this.sanskrit,
    required this.theme,
    this.day,
  });

  String getLocalizedTranslation(String lang) {
    return translation[lang] ?? translation['en'] ?? '';
  }

  factory DailyGitaWisdomModel.fromMap(Map<String, dynamic> map, String id) {
    return DailyGitaWisdomModel(
      id: id,
      source: map['source'] ?? map['reference'] ?? '',
      translation: Map<String, String>.from(map['translation'] ?? {}),
      slokaId: map['slokaId'],
      audioUrl: map['audioUrl'],
      date: map['date'] is Timestamp
          ? (map['date'] as Timestamp).toDate()
          : (map['date'] is String
              ? DateTime.tryParse(map['date'] as String)
              : null),
      sanskrit: map['sanskrit'] ?? '',
      theme: map['theme'] ?? '',
      day: map['day'] is int ? map['day'] as int : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'source': source,
      'translation': translation,
      if (slokaId != null) 'slokaId': slokaId,
      if (audioUrl != null) 'audioUrl': audioUrl,
      if (date != null) 'date': Timestamp.fromDate(date!),
      'sanskrit': sanskrit,
      'theme': theme,
      if (day != null) 'day': day,
    };
  }

  factory DailyGitaWisdomModel.fromFirestore(DocumentSnapshot doc) {
    return DailyGitaWisdomModel.fromMap(
        doc.data() as Map<String, dynamic>, doc.id);
  }
}
