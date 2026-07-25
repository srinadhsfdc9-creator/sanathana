import 'package:cloud_firestore/cloud_firestore.dart';

class ScriptureVerse {
  final String id;
  final String number;
  final String sanskrit;
  final String transliteration;
  final Map<String, String> translation;
  final Map<String, String>? wordByWord;

  const ScriptureVerse({
    required this.id,
    required this.number,
    required this.sanskrit,
    required this.transliteration,
    required this.translation,
    this.wordByWord,
  });

  String localizedTranslation(String lang) =>
      translation[lang] ?? translation['en'] ?? '';

  factory ScriptureVerse.fromMap(Map<String, dynamic> map) {
    return ScriptureVerse(
      id: map['id'] ?? '',
      number: map['number'] ?? '',
      sanskrit: map['sanskrit'] ?? '',
      transliteration: map['transliteration'] ?? '',
      translation: Map<String, String>.from(map['translation'] ?? {}),
      wordByWord: map['wordByWord'] != null
          ? Map<String, String>.from(map['wordByWord'])
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'number': number,
      'sanskrit': sanskrit,
      'transliteration': transliteration,
      'translation': translation,
      if (wordByWord != null) 'wordByWord': wordByWord,
    };
  }
}

class ScriptureChapter {
  final String id;
  final int number;
  final Map<String, String> title;
  final Map<String, String> description;
  final List<ScriptureVerse> verses;
  final Map<String, String> detailedSummary;
  final Map<String, String> keyEvents;
  final List<String> importantCharacters;
  final Map<String, String> spiritualLessons;
  final Map<String, dynamic> readingMode;
  final Map<String, String> formalQuote;
  final Map<String, String> storyContext;

  const ScriptureChapter({
    required this.id,
    required this.number,
    required this.title,
    required this.description,
    required this.verses,
    this.detailedSummary = const {},
    this.keyEvents = const {},
    this.importantCharacters = const [],
    this.spiritualLessons = const {},
    this.readingMode = const {},
    this.formalQuote = const {},
    this.storyContext = const {},
  });

  String localizedTitle(String lang) => title[lang] ?? title['en'] ?? id;
  String localizedDescription(String lang) =>
      description[lang] ?? description['en'] ?? '';
  String localizedFormalQuote(String lang) =>
      formalQuote[lang] ?? formalQuote['en'] ?? '';
  String localizedStoryContext(String lang) =>
      storyContext[lang] ?? storyContext['en'] ?? '';
  String localizedDetailedSummary(String lang) =>
      detailedSummary[lang] ?? detailedSummary['en'] ?? '';
  String localizedKeyEvents(String lang) =>
      keyEvents[lang] ?? keyEvents['en'] ?? '';
  String localizedSpiritualLessons(String lang) =>
      spiritualLessons[lang] ?? spiritualLessons['en'] ?? '';

  String localizedReadingModeIntroduction(String lang) {
    final intro = readingMode['introduction'];
    if (intro is Map) return intro[lang] ?? intro['en'] ?? '';
    return intro?.toString() ?? '';
  }

  String localizedReadingModeContent(String lang) {
    final content = readingMode['detailedReadingContent'];
    if (content is Map) return content[lang] ?? content['en'] ?? '';
    return content?.toString() ?? '';
  }

  String localizedReadingModeTakeaways(String lang) {
    final takeaways = readingMode['keyTakeaways'];
    if (takeaways is Map) return takeaways[lang] ?? takeaways['en'] ?? '';
    return takeaways?.toString() ?? '';
  }

  factory ScriptureChapter.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ScriptureChapter.fromMap(data, doc.id);
  }

  factory ScriptureChapter.fromMap(Map<String, dynamic> map, String docId) {
    return ScriptureChapter(
      id: docId,
      number: map['number'] ?? 0,
      title: Map<String, String>.from(map['title'] ?? {}),
      description: Map<String, String>.from(map['description'] ?? {}),
      verses: (map['verses'] as List<dynamic>? ?? [])
          .map((v) => ScriptureVerse.fromMap(Map<String, dynamic>.from(v)))
          .toList(),
      detailedSummary: Map<String, String>.from(map['detailedSummary'] ?? {}),
      keyEvents: Map<String, String>.from(map['keyEvents'] ?? {}),
      importantCharacters: List<String>.from(map['importantCharacters'] ?? []),
      spiritualLessons: Map<String, String>.from(map['spiritualLessons'] ?? {}),
      readingMode: Map<String, dynamic>.from(map['readingMode'] ?? {}),
      formalQuote: Map<String, String>.from(map['formalQuote'] ?? {}),
      storyContext: Map<String, String>.from(map['storyContext'] ?? {}),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'number': number,
      'title': title,
      'description': description,
      'verses': verses.map((v) => v.toMap()).toList(),
      'detailedSummary': detailedSummary,
      'keyEvents': keyEvents,
      'importantCharacters': importantCharacters,
      'spiritualLessons': spiritualLessons,
      'readingMode': readingMode,
      'formalQuote': formalQuote,
      'storyContext': storyContext,
    };
  }
}

class ScriptureModel {
  final String id;
  final Map<String, String> title;
  final Map<String, String> subtitle;
  final String category; // e.g. Shruti, Smriti
  final dynamic author; // Map or String
  final String language;
  final String image;
  final Map<String, String> overview;
  final List<ScriptureChapter> chapters;
  final int estimatedVerses;
  final int totalChapters;
  final Map<String, String> period;
  final Map<String, String> significance;
  final Map<String, dynamic> history;
  final Map<String, dynamic> spiritualSignificance;
  final List<dynamic> characters;
  final List<dynamic> timeline;

  const ScriptureModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.author,
    required this.language,
    required this.image,
    required this.overview,
    this.chapters = const [],
    this.estimatedVerses = 0,
    this.totalChapters = 0,
    this.period = const {},
    this.significance = const {},
    this.history = const {},
    this.spiritualSignificance = const {},
    this.characters = const [],
    this.timeline = const [],
  });

  String localizedTitle(String lang) => title[lang] ?? title['en'] ?? id;
  String localizedSubtitle(String lang) =>
      subtitle[lang] ?? subtitle['en'] ?? '';
  String localizedOverview(String lang) =>
      overview[lang] ?? overview['en'] ?? '';

  String localizedAuthor(String lang) {
    if (author is Map) {
      return author[lang] ?? author['en'] ?? '';
    }
    return author?.toString() ?? '';
  }

  String localizedPeriod(String lang) {
    if (period is Map) {
      return period[lang] ?? period['en'] ?? '';
    }
    return period.toString();
  }

  String localizedSignificance(String lang) {
    if (significance is Map) {
      return significance[lang] ?? significance['en'] ?? '';
    }
    return significance.toString();
  }

  String localizedHistoryOrigin(String lang) {
    final origin = history['origin'];
    if (origin is Map) return origin[lang] ?? origin['en'] ?? '';
    return origin?.toString() ?? '';
  }

  String localizedHistoryBackground(String lang) {
    final bg = history['historicalBackground'];
    if (bg is Map) return bg[lang] ?? bg['en'] ?? '';
    return bg?.toString() ?? '';
  }

  String localizedHistoryImportance(String lang) {
    final imp = history['importance'];
    if (imp is Map) return imp[lang] ?? imp['en'] ?? '';
    return imp?.toString() ?? '';
  }

  String localizedKeyTeachings(String lang) {
    final teachings = spiritualSignificance['keyTeachings'];
    if (teachings is Map) return teachings[lang] ?? teachings['en'] ?? '';
    return teachings?.toString() ?? '';
  }

  String localizedBenefitsOfReading(String lang) {
    final benefits = spiritualSignificance['benefitsOfReading'];
    if (benefits is Map) return benefits[lang] ?? benefits['en'] ?? '';
    return benefits?.toString() ?? '';
  }

  String localizedImportanceInSanatanaDharma(String lang) {
    final imp = spiritualSignificance['importanceInSanatanaDharma'];
    if (imp is Map) return imp[lang] ?? imp['en'] ?? '';
    return imp?.toString() ?? '';
  }

  factory ScriptureModel.fromFirestore(DocumentSnapshot doc,
      {List<ScriptureChapter> chapters = const []}) {
    final data = doc.data() as Map<String, dynamic>;
    return ScriptureModel.fromMap(data, doc.id, chapters: chapters);
  }

  factory ScriptureModel.fromMap(Map<String, dynamic> data, String id,
      {List<ScriptureChapter> chapters = const []}) {
    return ScriptureModel(
      id: id,
      title: Map<String, String>.from(data['title'] ?? {}),
      subtitle: Map<String, String>.from(data['subtitle'] ?? {}),
      category: data['category'] ?? '',
      author: data['author'] ?? '',
      language: data['language'] ?? '',
      image: data['image'] ?? '',
      overview: Map<String, String>.from(data['overview'] ?? {}),
      chapters: chapters,
      estimatedVerses: data['estimatedVerses'] ?? 0,
      totalChapters: data['totalChapters'] ?? 0,
      period: Map<String, String>.from(data['period'] ?? {}),
      significance: Map<String, String>.from(data['significance'] ?? {}),
      history: Map<String, dynamic>.from(data['history'] ?? {}),
      spiritualSignificance:
          Map<String, dynamic>.from(data['spiritualSignificance'] ?? {}),
      characters: List<dynamic>.from(data['characters'] ?? []),
      timeline: List<dynamic>.from(data['timeline'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'subtitle': subtitle,
      'category': category,
      'author': author,
      'language': language,
      'image': image,
      'overview': overview,
      'estimatedVerses': estimatedVerses,
      'totalChapters': totalChapters,
      'period': period,
      'significance': significance,
      'history': history,
      'spiritualSignificance': spiritualSignificance,
      'characters': characters,
      'timeline': timeline,
    };
  }
}
