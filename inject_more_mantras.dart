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
    'mantra_pranava': const SlokaModel(
      id: 'mantra_pranava',
      title: {'en': 'Pranava Mantra (Om)', 'te': 'ప్రణవ మంత్రం (ఓం)'},
      deity: 'Brahman',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: 'ఓం',
      transliteration: '',
      translations: {'en': 'Om'},
      wordByWord: [],
      explanation: {'en': 'The universal sound; the origin of all existence.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'om', 'meditation', 'peace'],
      source: 'Vedas',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_sahana_vavatu': const SlokaModel(
      id: 'mantra_sahana_vavatu',
      title: {'en': 'Shanti Mantra (Sahana Vavatu)', 'te': 'శాంతి మంత్రం'},
      deity: 'Brahman',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: '''ఓం సహ నావవతు
సహ నౌ భునక్తు
సహ వీర్యం కరవావహై
తేజస్వినావధీతమస్తు మా విద్విషావహై
ఓం శాంతిః శాంతిః శాంతిః''',
      transliteration: '',
      translations: {
        'en': '''Om Saha Navavatu
Saha Nau Bhunaktu
Saha Veeryam Karavavahai
Tejasvi Navadhitam Astu Ma Vidvishavahai
Om Shanti Shanti Shanti'''
      },
      wordByWord: [],
      explanation: {'en': 'A prayer between teacher and student for peaceful learning and unity.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shanti', 'peace', 'education'],
      source: 'Taittiriya Upanishad',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_asato_ma': const SlokaModel(
      id: 'mantra_asato_ma',
      title: {'en': 'Asato Ma Sadgamaya', 'te': 'అసతో మా సద్గమయ'},
      deity: 'Brahman',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: '''ఓం అసతో మా సద్గమయ
తమసో మా జ్యోతిర్గమయ
మృత్యోర్మా అమృతం గమయ
ఓం శాంతిః శాంతిః శాంతిః''',
      transliteration: '',
      translations: {
        'en': '''Om Asato Ma Sadgamaya
Tamaso Ma Jyotir Gamaya
Mrityor Ma Amritam Gamaya
Om Shanti Shanti Shanti'''
      },
      wordByWord: [],
      explanation: {'en': 'Lead me from ignorance to truth, darkness to light, death to immortality.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shanti', 'light', 'truth'],
      source: 'Brihadaranyaka Upanishad',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_navarna': const SlokaModel(
      id: 'mantra_navarna',
      title: {'en': 'Durga Navarna Mantra', 'te': 'దుర్గా నవార్ణ మంత్రం'},
      deity: 'Durga',
      deityCategory: 'devi',
      type: 'mantra',
      sanskrit: 'ఓం ఐం హ్రీం క్లీం చాముండాయై విచ్చే',
      transliteration: '',
      translations: {'en': 'Om Aim Hreem Kleem Chamundayai Vicche'},
      wordByWord: [],
      explanation: {'en': 'The most powerful Shakti mantra for strength, protection, and overcoming obstacles.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'durga', 'devi', 'protection', 'shakti'],
      source: 'Devi Mahatmyam',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_surya_gayatri': const SlokaModel(
      id: 'mantra_surya_gayatri',
      title: {'en': 'Surya Gayatri Mantra', 'te': 'సూర్య గాయత్రీ మంత్రం'},
      deity: 'Surya',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: '''ఓం భాస్కరాయ విద్మహే
మహద్యుతికరాయ ధీమహి
తన్నో ఆదిత్యః ప్రచోదయాత్''',
      transliteration: '',
      translations: {
        'en': '''Om Bhaskaraya Vidmahe
Mahadyutikaraya Dheemahi
Tanno Aditya Prachodayat'''
      },
      wordByWord: [],
      explanation: {'en': 'A prayer to the Sun God for physical health, stamina, and removing laziness.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'surya', 'health', 'energy'],
      source: 'Rig Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_rama_taraka': const SlokaModel(
      id: 'mantra_rama_taraka',
      title: {'en': 'Sri Rama Taraka Mantra', 'te': 'శ్రీ రామ తారక మంత్రం'},
      deity: 'Rama',
      deityCategory: 'vishnu',
      type: 'mantra',
      sanskrit: '''శ్రీ రామ రామ రామేతి
రమే రామే మనోరమే
సహస్రనామ తత్తుల్యం
రామ నామ వరాననే''',
      transliteration: '',
      translations: {
        'en': '''Sri Rama Rama Rameti
Rame Rame Manorame
Sahasranama Tattulyam
Rama Nama Varanane'''
      },
      wordByWord: [],
      explanation: {'en': 'Chanting this once is considered equivalent to chanting the entire Vishnu Sahasranama.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'rama', 'vishnu', 'peace'],
      source: 'Padma Purana',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_lokah_samastah': const SlokaModel(
      id: 'mantra_lokah_samastah',
      title: {'en': 'Universal Prayer (Lokah Samastah)', 'te': 'లోకాః సమస్తాః'},
      deity: 'Brahman',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: 'లోకాః సమస్తాః సుఖినో భవంతు',
      transliteration: '',
      translations: {'en': 'Lokah Samastah Sukhino Bhavantu'},
      wordByWord: [],
      explanation: {'en': 'A beautiful prayer meaning: "May all beings everywhere be happy and free."'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shanti', 'peace', 'universal'],
      source: 'Rig Veda',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_navagraha': const SlokaModel(
      id: 'mantra_navagraha',
      title: {'en': 'Navagraha Shanti Mantra', 'te': 'నవగ్రహ శాంతి మంత్రం'},
      deity: 'Navagraha',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: '''బ్రహ్మా మురారి స్త్రిపురాంతకారీ
భానుః శశీ భూమిసుతో బుధశ్చ
గురుశ్చ శుక్రః శని రాహు కేతవః
కుర్వంతు సర్వే మమ సుప్రభాతమ్''',
      transliteration: '',
      translations: {
        'en': '''Brahma Murari Tripurantakari
Bhanuh Shashi Bhumisutau Budhashcha
Gurushcha Shukrah Shani Rahu Ketavah
Kurvantu Sarve Mama Suprabhatam'''
      },
      wordByWord: [],
      explanation: {'en': 'Chanted in the morning to pacify astrological planetary defects and ensure an auspicious day.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'navagraha', 'peace', 'astrology'],
      source: 'Navagraha Stotram',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_shani': const SlokaModel(
      id: 'mantra_shani',
      title: {'en': 'Shani Beeja Mantra', 'te': 'శని బీజ మంత్రం'},
      deity: 'Shani',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: 'ఓం ప్రాం ప్రీం ప్రౌం సః శనైశ్చరాయ నమః',
      transliteration: '',
      translations: {'en': 'Om Pram Preem Proum Sah Shanaischaraya Namah'},
      wordByWord: [],
      explanation: {'en': 'Chanted to reduce the negative effects of Sade Sati and bring discipline.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'shani', 'navagraha', 'protection'],
      source: 'Navagraha Stotram',
      chantCount: 108,
      favouriteCount: 0,
    ),
    'mantra_guru_vandana': const SlokaModel(
      id: 'mantra_guru_vandana',
      title: {'en': 'Guru Vandana', 'te': 'గురు వందన'},
      deity: 'Guru',
      deityCategory: 'other',
      type: 'mantra',
      sanskrit: '''గురుర్బ్రహ్మా గురుర్విష్ణుః
గురుర్దేవో మహేశ్వరః
గురుః సాక్షాత్ పరబ్రహ్మ
తస్మై శ్రీ గురవే నమః''',
      transliteration: '',
      translations: {
        'en': '''Gurur Brahma Gurur Vishnu
Gurur Devo Maheshwarah
Guru Sakshat Parabrahma
Tasmai Shri Gurave Namah'''
      },
      wordByWord: [],
      explanation: {'en': 'Honors the Spiritual Teacher as the physical embodiment of the Holy Trinity.'},
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'guru', 'respect', 'wisdom'],
      source: 'Guru Gita',
      chantCount: 108,
      favouriteCount: 0,
    ),
""";

  final newContent = content.substring(0, insertIdx + 49) +
      '\n' +
      injectionStr +
      content.substring(insertIdx + 49);
  file.writeAsStringSync(newContent);
  print('Injected 10 more mantras!');
}
