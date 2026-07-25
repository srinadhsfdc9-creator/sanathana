import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/utils/script_transliterator.dart';

class WordMeaning {
  final String word;
  final String meaning;

  const WordMeaning({required this.word, required this.meaning});

  factory WordMeaning.fromMap(Map<String, dynamic> map) => WordMeaning(
        word: map['word'] ?? '',
        meaning: map['meaning'] ?? '',
      );
}

class SlokaModel {
  final String id;
  final Map<String, String> title;
  final String deity;
  final String deityCategory;
  final String type;
  final String sanskrit;
  final String transliteration;
  final Map<String, String> translations;
  final List<WordMeaning> wordByWord;
  final Map<String, String> explanation;
  final String? audioUrl;
  final String? audioArtist;
  final int audioDurationSeconds;
  final List<String> relatedTemples;
  final List<String> relatedSlokas;
  final List<String> tags;
  final String source;
  final int chantCount;
  final int favouriteCount;
  final DateTime? createdAt;

  // Premium fields for Stotrams
  final int? readingTimeMinutes;
  final String? difficulty;
  final String? recommendedAge;
  final Map<String, String>? recitationMethod;
  final Map<String, String>? bestTimeToChant;
  final Map<String, String>? spiritualBenefits;
  final Map<String, dynamic>? readingMode;
  final String? coverImagePrompt;
  final String? heroImagePrompt;

  const SlokaModel({
    required this.id,
    required this.title,
    required this.deity,
    required this.deityCategory,
    required this.type,
    required this.sanskrit,
    required this.transliteration,
    required this.translations,
    required this.wordByWord,
    required this.explanation,
    this.audioUrl,
    this.audioArtist,
    required this.audioDurationSeconds,
    required this.relatedTemples,
    required this.relatedSlokas,
    required this.tags,
    required this.source,
    required this.chantCount,
    required this.favouriteCount,
    this.createdAt,
    this.readingTimeMinutes,
    this.difficulty,
    this.recommendedAge,
    this.recitationMethod,
    this.bestTimeToChant,
    this.spiritualBenefits,
    this.readingMode,
    this.coverImagePrompt,
    this.heroImagePrompt,
  });

  String localizedTitle(String lang) => title[lang] ?? title['en'] ?? id;
  String translation(String lang) =>
      translations[lang] ?? translations['en'] ?? '';
  String localizedSanskrit(String lang) {
    if (lang == 'en') {
      if (type == 'mantra' && translations.containsKey('en')) {
        return translations['en']!;
      }
      if (transliteration.isNotEmpty) {
        return transliteration;
      }
    }
    return ScriptTransliterator.transliterate(sanskrit, lang);
  }

  bool get hasAudio => false;

  factory SlokaModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return SlokaModel.fromMap(data, doc.id);
  }

  factory SlokaModel.fromMap(Map<String, dynamic> data, String id) {
    // Map meaning/shortDescription to translations
    final translationsMap = data['translations'] != null
        ? Map<String, String>.from(data['translations'])
        : (data['meaning'] != null
            ? Map<String, String>.from(data['meaning'])
            : (data['shortDescription'] != null
                ? Map<String, String>.from(data['shortDescription'])
                : <String, String>{}));

    // Map benefits/spiritualBenefits to explanation
    final explanationMap = data['explanation'] != null
        ? Map<String, String>.from(data['explanation'])
        : (data['benefits'] != null
            ? Map<String, String>.from(data['benefits'])
            : (data['spiritualBenefits'] != null
                ? Map<String, String>.from(data['spiritualBenefits'])
                : <String, String>{}));

    // Map keywords to tags
    final tagsList =
        List<String>.from(data['tags'] ?? (data['keywords'] ?? []));

    // Handle premium details
    final recitationMethodMap = data['recitationMethod'] != null
        ? Map<String, String>.from(data['recitationMethod'] is Map
            ? data['recitationMethod']
            : {'en': data['recitationMethod'].toString()})
        : null;

    final bestTimeToChantMap = data['bestTimeToChant'] != null
        ? Map<String, String>.from(data['bestTimeToChant'] is Map
            ? data['bestTimeToChant']
            : {'en': data['bestTimeToChant'].toString()})
        : null;

    final spiritualBenefitsMap = data['spiritualBenefits'] != null
        ? Map<String, String>.from(data['spiritualBenefits'] is Map
            ? data['spiritualBenefits']
            : {'en': data['spiritualBenefits'].toString()})
        : null;

    final readingModeMap = data['readingMode'] != null
        ? Map<String, dynamic>.from(data['readingMode'])
        : null;

    return SlokaModel(
      id: id,
      title: Map<String, String>.from(data['title'] ?? {}),
      deity: data['deity'] ?? '',
      deityCategory: data['deityCategory'] ?? 'other',
      type: data['type'] ??
          (id.startsWith('mantra')
              ? 'mantra'
              : 'stotram'),
      sanskrit: data['sanskrit'] ?? (data['firstVerse'] ?? ''),
      transliteration: data['transliteration'] ?? '',
      translations: translationsMap,
      wordByWord: (data['wordByWord'] as List<dynamic>? ?? [])
          .map((e) => WordMeaning.fromMap(e as Map<String, dynamic>))
          .toList(),
      explanation: explanationMap,
      audioUrl: data['audioUrl'],
      audioArtist: data['audioArtist'],
      audioDurationSeconds: data['audioDurationSeconds'] ?? 0,
      relatedTemples: List<String>.from(data['relatedTemples'] ?? []),
      relatedSlokas: List<String>.from(data['relatedSlokas'] ?? []),
      tags: tagsList,
      source: data['source'] ?? (data['author'] ?? ''),
      chantCount: data['chantCount'] ?? 0,
      favouriteCount: data['favouriteCount'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      readingTimeMinutes: data['readingTimeMinutes'],
      difficulty: data['difficulty'],
      recommendedAge: data['recommendedAge'],
      recitationMethod: recitationMethodMap,
      bestTimeToChant: bestTimeToChantMap,
      spiritualBenefits: spiritualBenefitsMap,
      readingMode: readingModeMap,
      coverImagePrompt: data['coverImagePrompt'],
      heroImagePrompt: data['heroImagePrompt'],
    );
  }
}
