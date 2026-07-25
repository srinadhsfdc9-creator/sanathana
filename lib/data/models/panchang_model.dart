import 'package:cloud_firestore/cloud_firestore.dart';

class PanchangModel {
  final String id; // dateString e.g. "2025-03-15"
  final DateTime date;
  final String tithiName;
  final String tithiEndTime;
  final String nakshatra;
  final String yoga;
  final String karana;
  final String vara;
  final String sunrise;
  final String sunset;
  final String rahuKalam;
  final String yamagandam;
  final String durmuhurtam;
  final String? dailySlokaId;

  const PanchangModel({
    required this.id,
    required this.date,
    required this.tithiName,
    required this.tithiEndTime,
    required this.nakshatra,
    required this.yoga,
    required this.karana,
    required this.vara,
    required this.sunrise,
    required this.sunset,
    required this.rahuKalam,
    required this.yamagandam,
    required this.durmuhurtam,
    this.dailySlokaId,
  });

  factory PanchangModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PanchangModel.fromMap(data, doc.id);
  }

  factory PanchangModel.fromMap(Map<String, dynamic> data, String id) {
    return PanchangModel(
      id: id,
      date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      tithiName: (data['tithi'] as Map?)?['name'] ?? '',
      tithiEndTime: (data['tithi'] as Map?)?['endTime'] ?? '',
      nakshatra: data['nakshatra'] ?? '',
      yoga: data['yoga'] ?? '',
      karana: data['karana'] ?? '',
      vara: data['vara'] ?? '',
      sunrise: data['sunrise'] ?? '',
      sunset: data['sunset'] ?? '',
      rahuKalam: data['rahuKalam'] ?? '',
      yamagandam: data['yamagandam'] ?? '',
      durmuhurtam: data['durmuhurtam'] ?? '',
      dailySlokaId: data['dailySloka'],
    );
  }
}
