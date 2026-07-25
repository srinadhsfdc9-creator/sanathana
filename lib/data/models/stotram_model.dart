import 'package:cloud_firestore/cloud_firestore.dart';
import 'sloka_model.dart';

class StotramModel extends SlokaModel {
  const StotramModel({
    required super.id,
    required super.title,
    required super.deity,
    required super.deityCategory,
    required super.type,
    required super.sanskrit,
    required super.transliteration,
    required super.translations,
    required super.wordByWord,
    required super.explanation,
    super.audioUrl,
    super.audioArtist,
    required super.audioDurationSeconds,
    required super.relatedTemples,
    required super.relatedSlokas,
    required super.tags,
    required super.source,
    required super.chantCount,
    required super.favouriteCount,
    super.createdAt,
    super.readingTimeMinutes,
    super.difficulty,
    super.recommendedAge,
    super.recitationMethod,
    super.bestTimeToChant,
    super.spiritualBenefits,
    super.readingMode,
    super.coverImagePrompt,
    super.heroImagePrompt,
  });

  factory StotramModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return StotramModel.fromMap(data, doc.id);
  }

  factory StotramModel.fromMap(Map<String, dynamic> data, String id) {
    final sloka = SlokaModel.fromMap(data, id);
    return StotramModel(
      id: sloka.id,
      title: sloka.title,
      deity: sloka.deity,
      deityCategory: sloka.deityCategory,
      type: sloka.type,
      sanskrit: sloka.sanskrit,
      transliteration: sloka.transliteration,
      translations: sloka.translations,
      wordByWord: sloka.wordByWord,
      explanation: sloka.explanation,
      audioUrl: sloka.audioUrl,
      audioArtist: sloka.audioArtist,
      audioDurationSeconds: sloka.audioDurationSeconds,
      relatedTemples: sloka.relatedTemples,
      relatedSlokas: sloka.relatedSlokas,
      tags: sloka.tags,
      source: sloka.source,
      chantCount: sloka.chantCount,
      favouriteCount: sloka.favouriteCount,
      createdAt: sloka.createdAt,
      readingTimeMinutes: sloka.readingTimeMinutes,
      difficulty: sloka.difficulty,
      recommendedAge: sloka.recommendedAge,
      recitationMethod: sloka.recitationMethod,
      bestTimeToChant: sloka.bestTimeToChant,
      spiritualBenefits: sloka.spiritualBenefits,
      readingMode: sloka.readingMode,
      coverImagePrompt: sloka.coverImagePrompt,
      heroImagePrompt: sloka.heroImagePrompt,
    );
  }
}
