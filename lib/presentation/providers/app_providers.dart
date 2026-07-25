import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/hero_banners.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/repositories/temple_repository.dart';
import '../../data/repositories/sloka_repository.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/repositories/scripture_repository.dart';
import '../../data/repositories/journey_repository.dart';
import '../../data/repositories/mantra_repository.dart';
import '../../data/repositories/stotram_repository.dart';

import '../../data/repositories/daily_quote_repository.dart';
import '../../data/repositories/daily_gita_wisdom_repository.dart';
import '../../data/repositories/daily_japa_challenge_repository.dart';
import '../../data/models/temple_model.dart';
import '../../data/models/sloka_model.dart';
import '../../data/models/panchang_model.dart';
import '../../data/models/scripture_model.dart';
import '../../data/models/journey_model.dart';
import '../../data/models/mantra_model.dart';
import '../../data/models/stotram_model.dart';

import '../../data/models/daily_quote_model.dart';
import '../../data/models/daily_gita_wisdom_model.dart';
import '../../data/models/daily_japa_challenge_model.dart';

// Repositories
final templeRepositoryProvider = Provider<TempleRepository>((ref) {
  return TempleRepository();
});

final slokaRepositoryProvider = Provider<SlokaRepository>((ref) {
  return SlokaRepository();
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

final scriptureRepositoryProvider = Provider<ScriptureRepository>((ref) {
  return ScriptureRepository();
});

final journeyRepositoryProvider = Provider<JourneyRepository>((ref) {
  return JourneyRepository();
});

final mantraRepositoryProvider = Provider<MantraRepository>((ref) {
  return MantraRepository();
});

final stotramRepositoryProvider = Provider<StotramRepository>((ref) {
  return StotramRepository();
});



final dailyQuoteRepositoryProvider = Provider<DailyQuoteRepository>((ref) {
  return DailyQuoteRepository();
});

// Mantra data provider
final mantrasProvider = FutureProvider<List<MantraModel>>((ref) async {
  final repo = ref.read(mantraRepositoryProvider);
  return repo.getAllMantras();
});

// Stotram data provider
final stotramsProvider = FutureProvider<List<StotramModel>>((ref) async {
  final repo = ref.read(stotramRepositoryProvider);
  return repo.getAllStotrams();
});

final dailyGitaWisdomRepositoryProvider =
    Provider<DailyGitaWisdomRepository>((ref) {
  return DailyGitaWisdomRepository();
});

final dailyJapaChallengeRepositoryProvider =
    Provider<DailyJapaChallengeRepository>((ref) {
  return DailyJapaChallengeRepository();
});

// Auth state
final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

// Current language
final languageProvider = StateProvider<String>((ref) => 'en');

// Theme mode
final themeModeProvider = StateProvider<bool>(
    (ref) => true); // default to true = dark (Kailasa Night)

// ── Hero Banner (multi-select, persisted) ─────────────────────────────────────
final heroBannerProvider =
    StateNotifierProvider<HeroBannerNotifier, Set<String>>(
  (ref) => HeroBannerNotifier(),
);

class HeroBannerNotifier extends StateNotifier<Set<String>> {
  static const _prefsKey = 'hero_banner_ids';

  HeroBannerNotifier() : super(kDefaultHeroBannerIds) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey);
    if (saved != null && saved.isNotEmpty) {
      state = Set<String>.from(saved);
    }
  }

  Future<void> toggle(String id) async {
    final next = Set<String>.from(state);
    if (next.contains(id)) {
      if (next.length <= 1) return; // keep at least one selected
      next.remove(id);
    } else {
      next.add(id);
    }
    state = next;
    await _persist(next);
  }

  Future<void> setAll(Set<String> ids) async {
    if (ids.isEmpty) return;
    state = ids;
    await _persist(ids);
  }

  Future<void> _persist(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, ids.toList());
  }

  /// Returns banners in the order defined by kAllHeroBanners (preserves design order).
  List<HeroBanner> get activeBanners =>
      kAllHeroBanners.where((b) => state.contains(b.id)).toList();
}

// Temples
final jyotirlingasProvider = FutureProvider<List<TempleModel>>((ref) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTemplesByNetwork('jyotirlinga', limit: 20);
});

final shaktiPeethasProvider = FutureProvider<List<TempleModel>>((ref) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTemplesByNetwork('shakti_peetha', limit: 60);
});

final charDhamProvider = FutureProvider<List<TempleModel>>((ref) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTemplesByNetwork('char_dham', limit: 20);
});

final pancharamaProvider = FutureProvider<List<TempleModel>>((ref) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTemplesByNetwork('pancharama', limit: 20);
});

final divyaDesamProvider = FutureProvider<List<TempleModel>>((ref) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTemplesByNetwork('divyaDesam', limit: 110);
});

final allTemplesProvider =
    StateNotifierProvider<TempleListNotifier, AsyncValue<List<TempleModel>>>(
        (ref) {
  return TempleListNotifier(ref.read(templeRepositoryProvider));
});

class TempleListNotifier extends StateNotifier<AsyncValue<List<TempleModel>>> {
  final TempleRepository _repo;
  DocumentSnapshot? _lastDoc;
  bool _hasMore = true;

  TempleListNotifier(this._repo) : super(const AsyncValue.loading()) {
    loadMore();
  }

  Future<void> loadMore() async {
    if (!_hasMore) return;
    try {
      final items = await _repo.getAllTemples(limit: 20, lastDoc: _lastDoc);
      if (items.isEmpty) {
        _hasMore = false;
        return;
      }
      final lastId = items.last.id;
      _lastDoc = await FirebaseFirestore.instance
          .collection('temples')
          .doc(lastId)
          .get();

      final current = state.valueOrNull ?? [];
      state = AsyncValue.data([...current, ...items]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  void reset() {
    _lastDoc = null;
    _hasMore = true;
    state = const AsyncValue.loading();
    loadMore();
  }
}

// Slokas
final allSlokasProvider =
    StateNotifierProvider<SlokaListNotifier, AsyncValue<List<SlokaModel>>>(
        (ref) {
  return SlokaListNotifier(ref.read(slokaRepositoryProvider));
});

class SlokaListNotifier extends StateNotifier<AsyncValue<List<SlokaModel>>> {
  final SlokaRepository _repo;

  SlokaListNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  Future<void> load() async {
    try {
      final items = await _repo.getAllSlokas(limit: 20);
      state = AsyncValue.data(items);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

// Scriptures
final allScripturesProvider = FutureProvider<List<ScriptureModel>>((ref) async {
  final repo = ref.read(scriptureRepositoryProvider);
  return repo.getAllScriptures();
});

final scriptureDetailProvider =
    FutureProvider.family<ScriptureModel?, String>((ref, id) async {
  final repo = ref.read(scriptureRepositoryProvider);
  return repo.getScriptureById(id);
});

final scriptureChaptersProvider =
    FutureProvider.family<List<ScriptureChapter>, String>(
        (ref, scriptureId) async {
  final repo = ref.read(scriptureRepositoryProvider);
  return repo.getChapters(scriptureId);
});

final journeysProvider = FutureProvider<List<JourneyModel>>((ref) async {
  final repo = ref.read(journeyRepositoryProvider);
  return repo.getJourneys();
});



final dailyQuoteProvider = FutureProvider<DailyQuoteModel?>((ref) async {
  final repo = ref.read(dailyQuoteRepositoryProvider);
  return repo.getDailyQuote();
});

final dailyGitaWisdomProvider =
    FutureProvider<DailyGitaWisdomModel?>((ref) async {
  final repo = ref.read(dailyGitaWisdomRepositoryProvider);
  return repo.getDailyWisdom();
});

final dailyJapaChallengeProvider =
    FutureProvider<DailyJapaChallengeModel?>((ref) async {
  final repo = ref.read(dailyJapaChallengeRepositoryProvider);
  return repo.getDailyChallenge();
});

// Today's panchang
final todayPanchangProvider = FutureProvider<PanchangModel?>((ref) async {
  final now = DateTime.now();
  final dateStr =
      '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  final doc = await FirebaseFirestore.instance
      .collection('panchang')
      .doc(dateStr)
      .get();
  if (!doc.exists) return null;
  return PanchangModel.fromFirestore(doc);
});

// Daily sloka
final dailySlokaProvider = FutureProvider<SlokaModel?>((ref) async {
  final panchang = await ref.watch(todayPanchangProvider.future);
  if (panchang?.dailySlokaId == null) {
    final slokas =
        await ref.read(slokaRepositoryProvider).getAllSlokas(limit: 1);
    return slokas.isNotEmpty ? slokas.first : null;
  }
  return ref
      .read(slokaRepositoryProvider)
      .getSlokaById(panchang!.dailySlokaId!);
});

// Favourites
class SetPrefsNotifier extends StateNotifier<Set<String>> {
  final String _prefsKey;

  SetPrefsNotifier(this._prefsKey) : super({}) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey);
    if (saved != null) {
      state = Set<String>.from(saved);
    }
  }

  Future<void> toggle(String id) async {
    final newSet = Set<String>.from(state);
    if (newSet.contains(id)) {
      newSet.remove(id);
    } else {
      newSet.add(id);
    }
    state = newSet;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, newSet.toList());
  }
}

final favouriteTemplesProvider =
    StateNotifierProvider<SetPrefsNotifier, Set<String>>((ref) {
  return SetPrefsNotifier('favourite_temple_ids');
});

final favouriteSlokasProvider =
    StateNotifierProvider<SetPrefsNotifier, Set<String>>((ref) {
  return SetPrefsNotifier('favourite_sloka_ids');
});

final favouriteScripturesProvider =
    StateNotifierProvider<SetPrefsNotifier, Set<String>>((ref) {
  return SetPrefsNotifier('favourite_scripture_ids');
});

class NotificationsEnabledNotifier extends StateNotifier<bool> {
  static const _key = 'notifications_enabled';

  NotificationsEnabledNotifier() : super(true) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(_key) ?? true;
  }

  Future<void> toggle(bool value) async {
    state = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}

final notificationsEnabledProvider =
    StateNotifierProvider<NotificationsEnabledNotifier, bool>((ref) {
  return NotificationsEnabledNotifier();
});

class ContinueReadingItem {
  final String id;
  final String type;
  final String title;
  final String subtitle;
  final String routePath;
  final DateTime timestamp;

  const ContinueReadingItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.routePath,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'title': title,
      'subtitle': subtitle,
      'routePath': routePath,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory ContinueReadingItem.fromMap(Map<String, dynamic> map) {
    return ContinueReadingItem(
      id: map['id'] ?? '',
      type: map['type'] ?? '',
      title: map['title'] ?? '',
      subtitle: map['subtitle'] ?? '',
      routePath: map['routePath'] ?? '',
      timestamp:
          DateTime.parse(map['timestamp'] ?? DateTime.now().toIso8601String()),
    );
  }

  String toJson() => json.encode(toMap());

  factory ContinueReadingItem.fromJson(String source) =>
      ContinueReadingItem.fromMap(json.decode(source));
}

class ContinueReadingNotifier extends StateNotifier<List<ContinueReadingItem>> {
  static const _key = 'continue_reading_items';

  ContinueReadingNotifier() : super([]) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key);
    if (saved != null) {
      try {
        state = saved.map((s) => ContinueReadingItem.fromJson(s)).toList()
          ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
      } catch (_) {}
    }
  }

  Future<void> updateProgress({
    required String id,
    required String type,
    required String title,
    required String subtitle,
    required String routePath,
  }) async {
    final newItem = ContinueReadingItem(
      id: id,
      type: type,
      title: title,
      subtitle: subtitle,
      routePath: routePath,
      timestamp: DateTime.now(),
    );

    final newList = state.where((item) => item.id != id).toList();
    newList.insert(0, newItem);

    if (newList.length > 15) {
      newList.removeRange(15, newList.length);
    }

    state = newList;

    final prefs = await SharedPreferences.getInstance();
    final stringList = newList.map((item) => item.toJson()).toList();
    await prefs.setStringList(_key, stringList);
  }
}

final continueReadingProvider =
    StateNotifierProvider<ContinueReadingNotifier, List<ContinueReadingItem>>(
        (ref) {
  return ContinueReadingNotifier();
});

// Selected filter for temple list
final templeNetworkFilterProvider = StateProvider<String?>((ref) => null);
final slokaTypeFilterProvider = StateProvider<String?>((ref) => null);
final slokaDeityFilterProvider = StateProvider<String?>((ref) => null);

// Dynamic Search Providers
final searchTemplesProvider =
    FutureProvider.family<List<TempleModel>, String>((ref, query) async {
  if (query.trim().isEmpty) return [];
  final repo = ref.read(templeRepositoryProvider);
  final temples = await repo.getAllTemples(limit: 100);
  final lowerQuery = query.toLowerCase().trim();
  return temples.where((t) {
    final nameEn = t.name['en']?.toLowerCase() ?? '';
    final nameTe = t.name['te']?.toLowerCase() ?? '';
    final nameHi = t.name['hi']?.toLowerCase() ?? '';
    final deity = t.deity.toLowerCase();
    return nameEn.contains(lowerQuery) ||
        nameTe.contains(lowerQuery) ||
        nameHi.contains(lowerQuery) ||
        deity.contains(lowerQuery);
  }).toList();
});

final searchSlokasProvider =
    FutureProvider.family<List<SlokaModel>, String>((ref, query) async {
  if (query.trim().isEmpty) return [];
  final repo = ref.read(slokaRepositoryProvider);
  final slokas = await repo.getAllSlokas(limit: 100);
  final lowerQuery = query.toLowerCase().trim();
  return slokas.where((s) {
    final titleEn = s.title['en']?.toLowerCase() ?? '';
    final titleTe = s.title['te']?.toLowerCase() ?? '';
    final titleHi = s.title['hi']?.toLowerCase() ?? '';
    final deity = s.deity.toLowerCase();
    final hasMatchingTag =
        s.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    return titleEn.contains(lowerQuery) ||
        titleTe.contains(lowerQuery) ||
        titleHi.contains(lowerQuery) ||
        deity.contains(lowerQuery) ||
        hasMatchingTag;
  }).toList();
});

class JapaState {
  final int completedChants;
  final int targetChants;
  final String mantraName;
  final String timeSpent;
  final int streakDays;
  final Map<String, int> history;

  const JapaState({
    required this.completedChants,
    required this.targetChants,
    required this.mantraName,
    required this.timeSpent,
    required this.streakDays,
    required this.history,
  });

  JapaState copyWith({
    int? completedChants,
    int? targetChants,
    String? mantraName,
    String? timeSpent,
    int? streakDays,
    Map<String, int>? history,
  }) {
    return JapaState(
      completedChants: completedChants ?? this.completedChants,
      targetChants: targetChants ?? this.targetChants,
      mantraName: mantraName ?? this.mantraName,
      timeSpent: timeSpent ?? this.timeSpent,
      streakDays: streakDays ?? this.streakDays,
      history: history ?? this.history,
    );
  }
}

class JapaNotifier extends StateNotifier<JapaState> {
  static const _completedKey = 'japa_completed_chants';
  static const _targetKey = 'japa_target_chants';
  static const _mantraKey = 'japa_mantra_name';
  static const _timeKey = 'japa_time_spent';
  static const _streakKey = 'japa_streak_days';

  JapaNotifier()
      : super(const JapaState(
          completedChants: 0,
          targetChants: 108,
          mantraName: 'Om Namah Shivaya',
          timeSpent: '00:00',
          streakDays: 0,
          history: {},
        )) {
    _load();
  }

  String _todayDateStr() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final mantra = prefs.getString(_mantraKey) ?? 'Om Namah Shivaya';
    final target = prefs.getInt(_targetKey) ?? 108;
    final time = prefs.getString(_timeKey) ?? '00:00';

    Map<String, int> history = {};
    final historyJson = prefs.getString('japa_history_json');
    if (historyJson != null) {
      try {
        final decoded = json.decode(historyJson) as Map<String, dynamic>;
        history = decoded.map((k, v) => MapEntry(k, v as int));
      } catch (_) {}
    }

    final lastDate = prefs.getString('japa_last_date') ?? '';
    final todayStr = _todayDateStr();

    int completed = 0;
    if (lastDate == todayStr) {
      completed = prefs.getInt(_completedKey) ?? 0;
    } else {
      if (lastDate.isNotEmpty) {
        final lastDayCompleted = prefs.getInt(_completedKey) ?? 0;
        history[lastDate] = lastDayCompleted;
        await prefs.setString('japa_history_json', json.encode(history));
      }
      completed = 0;
      await prefs.setInt(_completedKey, 0);
      await prefs.setString('japa_last_date', todayStr);
    }

    int streak = prefs.getInt(_streakKey) ?? 0;
    state = JapaState(
      completedChants: completed,
      targetChants: target,
      mantraName: mantra,
      timeSpent: time,
      streakDays: streak,
      history: history,
    );

    // Initial streak calculation to keep it updated
    final calcStreak = _calculateStreak(history);
    if (calcStreak != streak) {
      state = state.copyWith(streakDays: calcStreak);
      await prefs.setInt(_streakKey, calcStreak);
    }

    if (history[todayStr] != completed) {
      await _updateHistory(completed);
    }
  }

  int _calculateStreak(Map<String, int> history) {
    int streak = 0;
    DateTime date = DateTime.now();

    final todayStr =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final todayCount = history[todayStr] ?? 0;

    bool checkFromToday = todayCount >= state.targetChants;
    if (!checkFromToday) {
      final yesterday = date.subtract(const Duration(days: 1));
      final yesterdayStr =
          '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
      final yesterdayCount = history[yesterdayStr] ?? 0;
      if (yesterdayCount < state.targetChants) {
        return 0;
      }
      date = yesterday;
    }

    while (true) {
      final dateStr =
          '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final count = history[dateStr] ?? 0;
      if (count >= state.targetChants) {
        streak++;
        date = date.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }

  Future<void> _updateHistory(int count) async {
    final today = _todayDateStr();
    final newHistory = Map<String, int>.from(state.history);
    newHistory[today] = count;

    final streak = _calculateStreak(newHistory);
    state = state.copyWith(history: newHistory, streakDays: streak);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('japa_history_json', json.encode(newHistory));
    await prefs.setInt(_streakKey, streak);
  }

  Future<void> incrementChant([int amount = 1]) async {
    final nextCompleted = state.completedChants + amount;
    state = state.copyWith(completedChants: nextCompleted);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_completedKey, nextCompleted);
    await _updateHistory(nextCompleted);
  }

  Future<void> changeMantra(String mantra, int defaultGoal) async {
    state = state.copyWith(
      mantraName: mantra,
      targetChants: defaultGoal,
      completedChants: 0,
    );
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_mantraKey, mantra);
    await prefs.setInt(_targetKey, defaultGoal);
    await prefs.setInt(_completedKey, 0);
    await _updateHistory(0);
  }

  Future<void> updateGoal(int goal) async {
    state = state.copyWith(targetChants: goal);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_targetKey, goal);
    // Re-verify streak in case goal changed
    final calcStreak = _calculateStreak(state.history);
    state = state.copyWith(streakDays: calcStreak);
    await prefs.setInt(_streakKey, calcStreak);
  }

  Future<void> markComplete() async {
    state = state.copyWith(completedChants: state.targetChants);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_completedKey, state.targetChants);
    await _updateHistory(state.targetChants);
  }

  Future<void> resetProgress() async {
    state = state.copyWith(completedChants: 0);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_completedKey, 0);
    await _updateHistory(0);
  }
}

final japaProvider = StateNotifierProvider<JapaNotifier, JapaState>((ref) {
  return JapaNotifier();
});
