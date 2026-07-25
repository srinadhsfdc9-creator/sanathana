import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:cloud_firestore/cloud_firestore.dart';

/// Run this once to seed sample data into Firestore.
/// Call SeedData.seedAll() from a debug menu or test.
class SeedData {
  static final _db = FirebaseFirestore.instance;

  static Future<void> seedAll() async {
    // Clear all target collections first to ensure clean state
    await _clearCollection('temples');
    await _clearCollection('slokas');
    await _clearCollection('mantras');
    await _clearCollection('stotrams');
    await _clearCollection('sahasranamams');
    await _clearCollection('rivers');
    await _clearScriptures();
    await _clearCollection('journeys');
    await _clearCollection('daily_quotes');
    await _clearCollection('daily_gita_wisdom');
    await _clearCollection('daily_japa_challenges');
    await _clearCollection('panchang');
    await _clearCollection('home_config');

    await _seedTemples();
    await _seedSlokas();
    await _seedRivers();
    await _seedScriptures();
    await _seedJourneys();
    await _seedDailyQuotes();
    await _seedDailyGitaWisdom();
    await _seedDailyJapaChallenges();
    await _seedPanchang();
    await _seedHomeConfig();
  }

  static Future<void> _clearCollection(String name) async {
    final snap = await _db.collection(name).get();
    if (snap.docs.isEmpty) return;
    final docs = snap.docs;
    for (var i = 0; i < docs.length; i += 450) {
      final chunk = docs.sublist(i, i + 450 > docs.length ? docs.length : i + 450);
      final batch = _db.batch();
      for (final doc in chunk) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    }
  }

  static Future<void> _clearScriptures() async {
    final scripturesSnap = await _db.collection('scriptures').get();
    for (final doc in scripturesSnap.docs) {
      final chaptersSnap = await doc.reference.collection('chapters').get();
      if (chaptersSnap.docs.isNotEmpty) {
        final deleteBatch = _db.batch();
        for (final chDoc in chaptersSnap.docs) {
          deleteBatch.delete(chDoc.reference);
        }
        await deleteBatch.commit();
      }
    }
    await _clearCollection('scriptures');
  }

  static Future<void> _seedTemples() async {
    // Clear existing temples to prevent duplicates from old IDs/schemas
    final existing = await _db.collection('temples').get();
    if (existing.docs.isNotEmpty) {
      final deleteBatch = _db.batch();
      for (final doc in existing.docs) {
        deleteBatch.delete(doc.reference);
      }
      await deleteBatch.commit();
    }

    final templeFiles = [
      'firebase_data/journeys/jyotirlingas.json',
      'firebase_data/journeys/shakti_peethas.json',
      'firebase_data/journeys/char_dham.json',
      'firebase_data/journeys/pancharama_kshetras.json',
    ];

    for (final filePath in templeFiles) {
      final jsonStr = await rootBundle.loadString(filePath);
      final List<dynamic> list = json.decode(jsonStr);

      final batch = _db.batch();
      for (final item in list) {
        final map = Map<String, dynamic>.from(item);
        final id = map['id'] as String;
        map['createdAt'] = FieldValue.serverTimestamp();
        batch.set(_db.collection('temples').doc(id), map);
      }
      await batch.commit();
    }
  }

  static Future<void> _seedSlokas() async {
    final slokaFiles = [
      ('firebase_data/mantras/mantras.json', 'mantra'),
      ('firebase_data/stotrams/stotrams.json', 'stotram'),
    ];

    for (final fileInfo in slokaFiles) {
      final jsonStr = await rootBundle.loadString(fileInfo.$1);
      final List<dynamic> list = json.decode(jsonStr);
      final type = fileInfo.$2;

      final batch = _db.batch();
      for (final item in list) {
        final map = Map<String, dynamic>.from(item);
        final id = map['id'] as String;
        map['type'] = type;
        map['createdAt'] = FieldValue.serverTimestamp();

        // Write to central slokas collection
        batch.set(_db.collection('slokas').doc(id), map);

        // Write to specific collection
        if (type == 'mantra') {
          batch.set(_db.collection('mantras').doc(id), map);
        } else if (type == 'stotram') {
          batch.set(_db.collection('stotrams').doc(id), map);
        } else if (type == 'sahasranama') {
          batch.set(_db.collection('sahasranamams').doc(id), map);
        }
      }
      await batch.commit();
    }
  }

  static Future<void> _seedRivers() async {
    final rivers = [
      {
        'id': 'river_ganga',
        'name': {'en': 'Ganga (Ganges)', 'te': 'గంగా నది'},
        'description': {
          'en':
              'The Ganga is the most sacred river in Hinduism. Rising from the Gangotri glacier in the Himalayas, it flows 2,525 km to the Bay of Bengal. It is personified as the goddess Ganga and is worshipped as a mother deity.',
          'te': 'గంగా హిందూ మతంలో అత్యంత పవిత్రమైన నది.',
        },
        'origin': 'Gangotri glacier, Uttarakhand',
        'length': '2,525 km',
        'states': [
          'Uttarakhand',
          'Uttar Pradesh',
          'Bihar',
          'Jharkhand',
          'West Bengal'
        ],
        'ghats': [
          {
            'name': 'Dashashwamedh Ghat, Varanasi',
            'location': 'Varanasi, UP',
            'significance':
                'The most famous ghat where Ganga Aarti is performed every evening.',
            'rituals': 'Ganga Aarti, morning bathing, shraddha rituals',
          },
          {
            'name': 'Har Ki Pauri, Haridwar',
            'location': 'Haridwar, Uttarakhand',
            'significance':
                'Where the Ganga enters the plains. Sacred for bathing during Kumbh Mela.',
            'rituals': 'Evening Aarti, Ganga Snan',
          },
        ],
        'pushkaram': {
          'yearCycle': 12,
          'lastYear': 2021,
          'nextYear': 2033,
          'description':
              'Ganga Pushkaram occurs once every 12 years when Jupiter enters Gemini.',
        },
        'nearbyTemples': ['jyotirlinga_kashi_vishwanath'],
        'images': [],
        'createdAt': FieldValue.serverTimestamp(),
      },
      {
        'id': 'river_godavari',
        'name': {'en': 'Godavari', 'te': 'గోదావరి'},
        'description': {
          'en':
              'The Godavari is the second-longest river in India after the Ganga. Known as the Dakshina Ganga (Ganga of the South), it is one of the most sacred rivers in Hindu tradition.',
          'te':
              'గోదావరి గంగ తర్వాత భారతదేశంలో రెంవ పొడవైన నది. దక్షిణ గంగ అని పిలుస్తారు.',
        },
        'origin': 'Trimbakeshwar, Nashik, Maharashtra',
        'length': '1,465 km',
        'states': ['Maharashtra', 'Telangana', 'Andhra Pradesh'],
        'ghats': [
          {
            'name': 'Pushkar Ghat, Rajahmundry',
            'location': 'Rajahmundry, AP',
            'significance': 'Main ghat during Godavari Pushkaram festival.',
            'rituals': 'Holy dip during Pushkaram, daily puja',
          },
        ],
        'pushkaram': {
          'yearCycle': 12,
          'lastYear': 2027,
          'nextYear': 2027,
          'description': 'Godavari Pushkaram occurs when Jupiter enters Leo.',
        },
        'nearbyTemples': [],
        'images': [],
        'createdAt': FieldValue.serverTimestamp(),
      },
    ];

    final batch = _db.batch();
    for (final river in rivers) {
      final id = river['id'] as String;
      batch.set(_db.collection('rivers').doc(id), river);
    }
    await batch.commit();
  }

  static String _mapScriptureImage(String docId) {
    if (docId.contains('gita')) return 'assets/images/gita_wisdom.png';
    return 'assets/images/journey_scriptures_new.jpg';
  }

  static List<Map<String, dynamic>> _standardizeVerses(
      List<dynamic> rawVerses) {
    return rawVerses.map((v) {
      final vMap = Map<String, dynamic>.from(v);
      return {
        'id': vMap['id'] ?? '',
        'number': vMap['number'] ?? '',
        'sanskrit': vMap['sanskrit'] ?? '',
        'transliteration': vMap['transliteration'] ?? '',
        'translation': vMap['translation'] ?? {},
        'wordByWord': vMap['wordByWord'] ?? {},
      };
    }).toList();
  }

  static Future<void> _seedScriptures() async {
    final scriptureFiles = [
      'firebase_data/scriptures/bhagavad_gita.json',
      'firebase_data/scriptures/ramayana.json',
      'firebase_data/scriptures/mahabharata.json',
    ];

    for (final filePath in scriptureFiles) {
      final jsonStr = await rootBundle.loadString(filePath);
      final Map<String, dynamic> data = json.decode(jsonStr);

      final String rawId = data['id'] ?? '';
      final docId = rawId;

      final basicInfo = data['basicInfo'] as Map<String, dynamic>? ?? {};

      final Map<String, dynamic> scriptureDoc = {
        'title': basicInfo['title'] ?? data['title'] ?? {},
        'subtitle': basicInfo['shortDescription'] ?? {},
        'category': data['type'] ?? data['category'] ?? '',
        'author': basicInfo['author'] ?? {},
        'language': 'Sanskrit',
        'image': _mapScriptureImage(docId),
        'overview': basicInfo['longDescription'] ?? {},
        'totalChapters': basicInfo['totalChapters'] ??
            basicInfo['totalKandas'] ??
            basicInfo['totalParvas'] ??
            basicInfo['totalSamhitas'] ??
            basicInfo['totalSections'] ??
            basicInfo['totalSkandhas'] ??
            0,
        'estimatedVerses': basicInfo['estimatedVerses'] ?? 0,
        'period': basicInfo['period'] ?? {},
        'significance': basicInfo['significance'] ?? {},
        'history': data['history'] ?? {},
        'spiritualSignificance': data['spiritualSignificance'] ?? {},
        'characters': data['characters'] ?? [],
        'timeline': data['timeline'] ?? [],
        'createdAt': FieldValue.serverTimestamp(),
      };

      await _db.collection('scriptures').doc(docId).set(scriptureDoc);

      List<dynamic> subdivisions = [];
      if (data.containsKey('chapters')) {
        subdivisions = data['chapters'] ?? [];
      } else if (data.containsKey('kandas')) {
        subdivisions = data['kandas'] ?? [];
      } else if (data.containsKey('parvas')) {
        subdivisions = data['parvas'] ?? [];
      } else if (data.containsKey('samhitas')) {
        subdivisions = data['samhitas'] ?? [];
      } else if (data.containsKey('sections')) {
        subdivisions = data['sections'] ?? [];
      } else if (data.containsKey('skandhas')) {
        subdivisions = data['skandhas'] ?? [];
      }

      final batch = _db.batch();
      for (final sub in subdivisions) {
        final subMap = Map<String, dynamic>.from(sub);
        final String subId = subMap['id'] ?? '';
        final int order = subMap['order'] ?? subMap['chapterNumber'] ?? 0;

        final Map<String, dynamic> standardizedSub = {
          'number': order,
          'title': subMap['name'] ?? subMap['title'] ?? {},
          'description':
              subMap['shortDescription'] ?? subMap['description'] ?? {},
          'verses': _standardizeVerses(subMap['verses'] ?? []),
          'detailedSummary': subMap['detailedSummary'] ?? {},
          'keyEvents': subMap['keyEvents'] ?? {},
          'importantCharacters': subMap['importantCharacters'] ?? [],
          'spiritualLessons': subMap['spiritualLessons'] ?? {},
          'readingMode': subMap['readingMode'] ?? {},
        };

        final docRef = _db
            .collection('scriptures')
            .doc(docId)
            .collection('chapters')
            .doc(subId);
        batch.set(docRef, standardizedSub);
      }
      await batch.commit();
    }
  }

  static Future<void> _seedJourneys() async {
    final journeys = [
      {
        'title': '12 Jyotirlingas',
        'subtitle': 'Sacred abodes of Lord Shiva',
        'image': 'assets/images/journey_jyotirlinga_new.png',
        'route': '/temples',
        'networkKey': 'jyotirlinga',
      },
      {
        'title': '51 Shakti Peethas',
        'subtitle': 'Sacred powers of the Divine Mother',
        'image': 'assets/images/journey_shaktipeetha_new.jpg',
        'route': '/temples',
        'networkKey': 'shaktiPeetha',
      },
      {
        'title': 'Char Dham',
        'subtitle': '4 Holy destinations of liberation',
        'image': 'assets/images/journey_chardham_new.jpg',
        'route': '/temples',
        'networkKey': 'charDham',
      },
      {
        'title': 'Pancharama Kshetras',
        'subtitle': '5 Sacred Shiva temples of Andhra Pradesh',
        'image': 'assets/images/journey_pancharama.png',
        'route': '/temples',
        'networkKey': 'pancharama',
      },
      {
        'title': 'Scriptures',
        'subtitle': 'Timeless wisdom of the ages',
        'image': 'assets/images/journey_scriptures_new.jpg',
        'route': '/scriptures',
      },
    ];

    final batch = _db.batch();
    int idx = 0;
    for (final journey in journeys) {
      final id = 'journey_${idx++}';
      batch.set(_db.collection('journeys').doc(id), journey);
    }
    await batch.commit();
  }

  static Future<void> _seedDailyQuotes() async {
    final jsonStr =
        await rootBundle.loadString('firebase_data/home/daily_quotes.json');
    final List<dynamic> list = json.decode(jsonStr);

    final batch = _db.batch();
    for (final item in list) {
      final map = Map<String, dynamic>.from(item);
      final id = map['id'] as String;
      map['createdAt'] = FieldValue.serverTimestamp();
      batch.set(_db.collection('daily_quotes').doc(id), map);
    }
    await batch.commit();
  }

  static Future<void> _seedDailyGitaWisdom() async {
    final jsonStr = await rootBundle
        .loadString('firebase_data/home/daily_gita_wisdom.json');
    final List<dynamic> list = json.decode(jsonStr);

    final batch = _db.batch();
    for (final item in list) {
      final map = Map<String, dynamic>.from(item);
      final id = map['id'] as String;
      map['createdAt'] = FieldValue.serverTimestamp();
      batch.set(_db.collection('daily_gita_wisdom').doc(id), map);
    }
    await batch.commit();
  }

  static Future<void> _seedDailyJapaChallenges() async {
    final jsonStr =
        await rootBundle.loadString('firebase_data/challenges/challenges.json');
    final List<dynamic> list = json.decode(jsonStr);

    final batch = _db.batch();
    for (final item in list) {
      final map = Map<String, dynamic>.from(item);
      final id = map['id'] as String;

      final String mantraNameVal = map['mantraName'] ??
          (map['title'] is Map
              ? (map['title']['en'] ?? '')
              : (map['title']?.toString() ?? ''));
      final int targetChantsVal =
          map['targetChants'] ?? map['dailyTarget'] ?? 0;

      final standardized = {
        'mantraName': mantraNameVal,
        'targetChants': targetChantsVal,
        'date': map['date'] ?? Timestamp.fromDate(DateTime.now()),
        'createdAt': FieldValue.serverTimestamp(),
      };

      batch.set(_db.collection('daily_japa_challenges').doc(id), standardized);
    }
    await batch.commit();
  }

  static Future<void> _seedPanchang() async {
    final jsonStr = await rootBundle
        .loadString('firebase_data/panchangam/sample_panchang.json');
    final List<dynamic> list = json.decode(jsonStr);

    final batch = _db.batch();
    for (final item in list) {
      final map = Map<String, dynamic>.from(item);
      final id = map['id'] as String;
      if (map['date'] != null) {
        map['date'] = Timestamp.fromDate(DateTime.parse(map['date']));
      }
      map['createdAt'] = FieldValue.serverTimestamp();
      batch.set(_db.collection('panchang').doc(id), map);
    }
    await batch.commit();
  }

  static Future<void> _seedHomeConfig() async {
    final jsonStr = await rootBundle.loadString('firebase_data/home/home.json');
    final List<dynamic> list = json.decode(jsonStr);

    final batch = _db.batch();
    for (final item in list) {
      final map = Map<String, dynamic>.from(item);
      final id = map['id'] as String;
      map['createdAt'] = FieldValue.serverTimestamp();
      batch.set(_db.collection('home_config').doc(id), map);
    }
    await batch.commit();
  }
}
