import 'package:cloud_firestore/cloud_firestore.dart';

class DailyQuoteModel {
  final String id;
  final Map<String, String> quote;
  final String author;
  final DateTime? date;
  final int? day;
  final String? deityCategory;

  const DailyQuoteModel({
    required this.id,
    required this.quote,
    required this.author,
    this.date,
    this.day,
    this.deityCategory,
  });

  String getLocalizedQuote(String lang) {
    return quote[lang] ?? quote['en'] ?? '';
  }

  factory DailyQuoteModel.fromMap(Map<String, dynamic> map, String id) {
    final quoteMap = map['quote'] != null
        ? Map<String, String>.from(map['quote'] is Map
            ? map['quote']
            : {'en': map['quote'].toString()})
        : (map['text'] != null
            ? Map<String, String>.from(map['text'] is Map
                ? map['text']
                : {'en': map['text'].toString()})
            : <String, String>{});

    return DailyQuoteModel(
      id: id,
      quote: quoteMap,
      author: map['author'] ?? map['source'] ?? '',
      date: map['date'] is Timestamp
          ? (map['date'] as Timestamp).toDate()
          : (map['date'] is String
              ? DateTime.tryParse(map['date'] as String)
              : null),
      day: map['day'] is int ? map['day'] as int : null,
      deityCategory: map['deityCategory'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'quote': quote,
      'author': author,
      if (date != null) 'date': Timestamp.fromDate(date!),
      if (day != null) 'day': day,
      if (deityCategory != null) 'deityCategory': deityCategory,
    };
  }

  factory DailyQuoteModel.fromFirestore(DocumentSnapshot doc) {
    return DailyQuoteModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
  }
}
