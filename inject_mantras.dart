import 'dart:io';

void main() {
  final file = File('lib/data/repositories/local_devotional_data.dart');
  var content = file.readAsStringSync();

  final insertIdx =
      content.indexOf('static final Map<String, SlokaModel> slokas = {');
  if (insertIdx == -1) {
    print('Could not find slokas map');
    return;
  }

  final injectionStr = """
    'mantra_003_gayatri': const SlokaModel(
      id: 'mantra_003_gayatri',
      title: {'en': 'Gayatri Mantra', 'te': 'గాయత్రీ మంత్రం'},
      deity: 'Saraswati',
      deityCategory: 'devi',
      type: 'mantra',
      sanskrit: '''ఓం భూర్భువః స్వః
తత్ సవితుర్ వరేణ్యం
భర్గో దేవస్య ధీమహి
ధియో యో నః ప్రచోదయాత్''',
      transliteration: '',
      translations: {
        'en': '''Om Bhur Bhuvah Swah
Tat Savitur Varenyam
Bhargo Devasya Dheemahi
Dhiyo Yo Nah Prachodayat'''
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'gayatri', 'peace', 'vedic'],
      source: 'Rig Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_004_mahamrityunjaya': const SlokaModel(
      id: 'mantra_004_mahamrityunjaya',
      title: {'en': 'Maha Mrityunjaya Mantra', 'te': 'మహా మృత్యుంజయ మంత్రం'},
      deity: 'Shiva',
      deityCategory: 'shiva',
      type: 'mantra',
      sanskrit: '''ఓం త్ర్యంబకం యజామహే
సుగంధిం పుష్టివర్ధనం
ఉర్వారుకమివ బంధనాన్
మృత్యోర్ముక్షీయ మామృతాత్''',
      transliteration: '',
      translations: {
        'en': '''Om Tryambakam Yajamahe
Sugandhim Pushtivardhanam
Urvarukamiva Bandhanan
Mrityor Mukshiya Maamritat'''
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shiva', 'healing', 'moksha'],
      source: 'Rig Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_shivaya': const SlokaModel(
      id: 'mantra_shivaya',
      title: {'en': 'Om Namah Shivaya', 'te': 'ఓం నమః శివాయ'},
      deity: 'Shiva',
      deityCategory: 'shiva',
      type: 'mantra',
      sanskrit: 'ఓం నమః శివాయ',
      transliteration: '',
      translations: {'en': 'Om Namah Shivaya'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shiva', 'panchakshari'],
      source: 'Yajur Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_narayanaya': const SlokaModel(
      id: 'mantra_narayanaya',
      title: {'en': 'Om Namo Narayanaya', 'te': 'ఓం నమో నారాయణాయ'},
      deity: 'Vishnu',
      deityCategory: 'vishnu',
      type: 'mantra',
      sanskrit: 'ఓం నమో నారాయణాయ',
      transliteration: '',
      translations: {'en': 'Om Namo Narayanaya'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'vishnu', 'ashtakshari'],
      source: 'Sama Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_hare_krishna': const SlokaModel(
      id: 'mantra_hare_krishna',
      title: {'en': 'Hare Krishna Mahamantra', 'te': 'హరే కృష్ణ మహామంత్రం'},
      deity: 'Krishna',
      deityCategory: 'vishnu',
      type: 'mantra',
      sanskrit: '''హరే కృష్ణ హరే కృష్ణ
కృష్ణ కృష్ణ హరే హరే
హరే రామ హరే రామ
రామ రామ హరే హరే''',
      transliteration: '',
      translations: {
        'en': '''Hare Krishna Hare Krishna
Krishna Krishna Hare Hare
Hare Rama Hare Rama
Rama Rama Hare Hare'''
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'krishna', 'vishnu', 'bhakti'],
      source: 'Kali-Santarana Upanishad',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_ganesha': const SlokaModel(
      id: 'mantra_ganesha',
      title: {'en': 'Ganesha Mantra', 'te': 'గణపతి మంత్రం'},
      deity: 'Ganesha',
      deityCategory: 'ganesha',
      type: 'mantra',
      sanskrit: 'ఓం గం గణపతయే నమః',
      transliteration: '',
      translations: {'en': 'Om Gam Ganapataye Namah'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'ganesha', 'success', 'obstacles'],
      source: 'Ganapati Upanishad',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_saraswati': const SlokaModel(
      id: 'mantra_saraswati',
      title: {'en': 'Saraswati Mantra', 'te': 'సరస్వతి మంత్రం'},
      deity: 'Saraswati',
      deityCategory: 'devi',
      type: 'mantra',
      sanskrit: 'ఓం ఐం సరస్వత్యై నమః',
      transliteration: '',
      translations: {'en': 'Om Aim Saraswatyai Namah'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'saraswati', 'devi', 'wisdom', 'knowledge'],
      source: 'Saraswati Suktam',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_mahalakshmi': const SlokaModel(
      id: 'mantra_mahalakshmi',
      title: {'en': 'Mahalakshmi Mantra', 'te': 'మహాలక్ష్మీ మంత్రం'},
      deity: 'Lakshmi',
      deityCategory: 'devi',
      type: 'mantra',
      sanskrit: 'ఓం శ్రీ మహాలక్ష్మ్యై నమః',
      transliteration: '',
      translations: {'en': 'Om Shree Mahalakshmyai Namah'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'lakshmi', 'devi', 'wealth', 'prosperity'],
      source: 'Sri Suktam',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_durga': const SlokaModel(
      id: 'mantra_durga',
      title: {'en': 'Durga Mantra', 'te': 'దుర్గా మంత్రం'},
      deity: 'Durga',
      deityCategory: 'devi',
      type: 'mantra',
      sanskrit: 'ఓం దుం దుర్గాయై నమః',
      transliteration: '',
      translations: {'en': 'Om Dum Durgayai Namah'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'durga', 'devi', 'protection', 'strength'],
      source: 'Durga Saptashati',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_hanuman': const SlokaModel(
      id: 'mantra_hanuman',
      title: {'en': 'Hanuman Mantra', 'te': 'హనుమాన్ మంత్రం'},
      deity: 'Hanuman',
      deityCategory: 'hanuman',
      type: 'mantra',
      sanskrit: 'ఓం శ్రీ హనుమతే నమః',
      transliteration: '',
      translations: {'en': 'Om Shri Hanumate Namah'},
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'hanuman', 'courage', 'devotion'],
      source: 'Hanuman Chalisa',
      chantCount: 108,
      favouriteCount: 0,
    ),
""";

  final newContent = content.substring(0, insertIdx + 49) +
      '\n' +
      injectionStr +
      content.substring(insertIdx + 49);
  file.writeAsStringSync(newContent);
  print('Injected 10 mantras!');
}
