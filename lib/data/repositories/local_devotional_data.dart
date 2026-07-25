import '../models/sloka_model.dart';

class RepresentativeName {
  final String sanskrit;
  final String englishMeaning;
  final String teluguMeaning;

  const RepresentativeName({
    required this.sanskrit,
    required this.englishMeaning,
    required this.teluguMeaning,
  });
}

class LocalDevotionalData {
  static final Map<String, SlokaModel> slokas = {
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
      explanation: {
        'en':
            'A prayer between teacher and student for peaceful learning and unity.'
      },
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
      explanation: {
        'en':
            'Lead me from ignorance to truth, darkness to light, death to immortality.'
      },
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
      explanation: {
        'en':
            'The most powerful Shakti mantra for strength, protection, and overcoming obstacles.'
      },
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
      explanation: {
        'en':
            'A prayer to the Sun God for physical health, stamina, and removing laziness.'
      },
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
      explanation: {
        'en':
            'Chanting this once is considered equivalent to chanting the entire Vishnu Sahasranama.'
      },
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
      explanation: {
        'en':
            'A beautiful prayer meaning: "May all beings everywhere be happy and free."'
      },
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
      explanation: {
        'en':
            'Chanted in the morning to pacify astrological planetary defects and ensure an auspicious day.'
      },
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
      explanation: {
        'en':
            'Chanted to reduce the negative effects of Sade Sati and bring discipline.'
      },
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
      explanation: {
        'en':
            'Honors the Spiritual Teacher as the physical embodiment of the Holy Trinity.'
      },
      audioDurationSeconds: 0,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['mantra', 'guru', 'respect', 'wisdom'],
      source: 'Guru Gita',
      chantCount: 108,
      favouriteCount: 0,
    ),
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
    'stotram_lingashtakam': const SlokaModel(
      id: 'stotram_lingashtakam',
      title: {'en': 'Lingashtakam', 'te': 'లింగాష్టకం'},
      deity: 'Shiva',
      deityCategory: 'shiva',
      type: 'stotram',
      sanskrit: 'లింగాష్టకం',
      transliteration: '''Brahma Muraari Surarchita Lingam
Nirmala Bhaashita Shobhita Lingam
Janmaja Dukha Vinaashaka Lingam
Tat-Pranamaami Sadaashiva Lingam

Devamuni Pravaraarchita Lingam
Kaama-Daha Karunaakara Lingam
Raavana Darpa Vinaashana Lingam
Tat-Pranamaami Sadaashiva Lingam

Sarva Sugandha Sulepita Lingam
Buddhi Vivardhana Kaarana Lingam
Siddha Suraasura Vandita Lingam
Tat-Pranamaami Sadaashiva Lingam

Kanaka Mahaamani Bhushita Lingam
Phanipati Veshtita Shobhita Lingam
Daksha Suyajna Vinaashana Lingam
Tat-Pranamaami Sadaashiva Lingam

Kunkuma Chandana Lepita Lingam
Pankaja Haara Sushobhita Lingam
Sanchita Paapa Vinaashana Lingam
Tat-Pranamaami Sadaashiva Lingam

Devaganaarchita Sevita Lingam
Bhaavair-Bhakti Bhireva Cha Lingam
Dinakara Koti Prabhakara Lingam
Tat-Pranamaami Sadaashiva Lingam

Ashta Dalopari Veshtita Lingam
Sarva Samudbhava Kaarana Lingam
Ashta Daridra Vinaashana Lingam
Tat-Pranamaami Sadaashiva Lingam

Suraguru Suravara Pujita Lingam
Suravana Pushpa Sadaarchita Lingam
Paraatparam Paramatmaka Lingam
Tat-Pranamaami Sadaashiva Lingam''',
      translations: {
        'en': 'I bow to that Sadaashiva Lingam, which is worshipped by Brahma, Vishnu and the Gods, which is pure and resplendent, and which destroys the sorrows of birth and death.',
        'te': 'బ్రహ్మ, విష్ణు, దేవతలచే పూజింపబడే సదాశివ లింగానికి నా నమస్కారములు.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 180,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'shiva', 'lingam'],
      source: 'Traditional',
      chantCount: 0,
      favouriteCount: 0,
    ),

    'stotram_shiva_tandava': const SlokaModel(
      id: 'stotram_shiva_tandava',
      title: {'en': 'Shiva Tandava Stotram', 'te': 'శివ తాండవ స్తోత్రం'},
      deity: 'Shiva',
      deityCategory: 'shiva',
      type: 'stotram',
      sanskrit: 'శివ తాండవ స్తోత్రం',
      transliteration: '''Jataatavee galajjala pravaaha paavitasthale
Galevalambya lambitaam bhujanga tungamaalikaam
Damad damad damaddama ninadavad damarvayam
Chakaara chandatandavam tanotu nah shivah shivam

Jataakataaha sambhrama bhramannilimpanirjhari
Vilolavee chivallari viraajamaanamurdhani
Dhagaddhagaddhagajjvalal lalaatapatta paavake
Kishora chandrashekhare ratih pratikshanam maman

Dharadharendranandini vilaasabandhubandhura
Sphuraddigantasantati pramodamaanamaanase
Krupaakatakshadhorani niruddhadurdharapadi
Kvachiddigambare manovinodametu vastuni

Jataabhujangapingala sphuratphanamaniprabha
Kadambakunkumadrava praliptadigvadhumukhe
Madaandhasindhurasphurat tvaguttariyamedure
Manovinodamadbhutam bibhartu bhutabhartari

Sahasralochanaprabhrut yaśeshalekhashekhara
Prasunadhulidhorani vidhusaranghripithabhuh
Bhujangaraajamaalaya nibaddhajaatajutaka
Shriyai chiraya jaayatam chakorabandhushekharah

Lalaatachatvarajvalad dhananjayasphulingabha
Nipitapanchasayakam namannilimpanayakam
Sudhamayukhalekhaya virajamanashekharam
Mahakapalisampadeshirojataalamastunah

Karalachalabhalapattigadhagaddhagajjvala
Ddhananjayahutikruti prachandapanchasayake
Dharadharendranandini kuchagrachitrapatraka
Prakalpanaikashilpini trilochaneratirmama

Navinameghamandali niruddhadurdharasphurat
Kuhunitithinitamah prabandhabaddhakandharah
Nilimpanirjharisthasta nittuvitahsindhurah
Kalanidhanabandhurah shriyam jagaddhurandharah

Prafullanilapankaja prapanchakalimaprabha
Valambikanthakandali ruchiprabaddhakandharam
Smarachchidam purachchidam bhavachchidam makhachchidam
Gajachchidandhakachchidam tamantakachchidam bhaje

Akharvagarvasarvamangalaakalatmakandala
Pravicharamachanachamarapradipasthastama
Tripuranashanandini visarga vishvanandini
Vidambitananendubhuh prasannatam pratanvatu

Jayatvadabhravibhrama bhramadbhujangamashvasa
Dvinirgamatkramasphurat karalabhaalahavyavat
Dhimidhimiddhimidhvanan mrudangatungamangala
Dhvanikramapravartita prachandatandavah shivah

Dhrushadvichitratalpaka yorabhujangamauktika
Srajoragarishtharatna loshtakashmakhadayoh
Suhrupakshapakshayos trunavindaravindayoh
Kada sadashivam bhajamyaham samapravruttikah

Kada nilimpanirjhari nikunjakotare vasan
Vimuktadurmatih sada shirah sthamanjalim vahan
Vimuktalololochano lalaamabhalalagnakah
Shiveti mantramuchcharan kada sukhi bhavamyaham

Imam hi nityamevamukta muttamottamam stavam
Pathansmaranbruvannaro vishuddhimetisantatam
Hare gurau subhaktimashu yati nanyatha gatim
Vimohanam hi dehinam sushankarasya chintanam

Pujavasanasamaye dashavaktragitam
Yah shambhupujanaparam pathati pradoshe
Tasya sthiram rathagajendraturangayuktam
Lakshmim sadaiva sumukhim pradadati shambhuh''',
      translations: {
        'en': 'The Shiva Tandava Stotram describes the cosmic dance of Lord Shiva.',
        'te': 'శివ తాండవ స్తోత్రం శివుని విశ్వ నృత్యమును వర్ణిస్తుంది.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 420,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'shiva', 'tandava'],
      source: 'Ravana',
      chantCount: 0,
      favouriteCount: 0,
    ),

    'stotram_venkateswara_suprabhatam': const SlokaModel(
      id: 'stotram_venkateswara_suprabhatam',
      title: {'en': 'Venkateswara Suprabhatam', 'te': 'వేంకటేశ్వర సుప్రభాతం'},
      deity: 'Vishnu',
      deityCategory: 'vishnu',
      type: 'stotram',
      sanskrit: 'వేంకటేశ్వర సుప్రభాతం',
      transliteration: '''Kausalya supraja Rama purva sandhya pravartate
Uttiṣhṭha narasardula kartavyam daivamahnikam

Uttishthottishtha Govinda uttishtha Garudadhvaja
Uttishtha Kamalakantha trailokyam mangalam kuru

Matassamastajagatam madhukaitabhare
Vakshoviharini manohara divyamurte
Srisvamini sritajanapriya danasile
Srivenkatesadayite tava suprabhatam

Tava suprabhatamaravindalochane
Bhavatu prasannamukhachandramandale
Vidhisankarendravanitabhirarchite
Vrsasailanathanadayite dayanidhe

Atryadisaaptarushayas samupasya sandhyam
Aakasasindhukamalani manoharani
Aadaya padayugamarchayitum prapanna
Seshadrisekhara vibho tava suprabhatam

Panchananabjabhava sanmukhavasavadyah
Traivikramadicharitam vibudhasstuvanti
Bhashapatipathati vasarasuddhimaarat
Seshadrisekhara vibho tava suprabhatam

Isatpraphullasarasiruha narikela
Pugadrumadisumanohara palikanam
Aavati mandamanilah sah divyagandhaih
Seshadrisekhara vibho tava suprabhatam

Unmilya netrayugamamuttamapanjarasthah
Patravasitashukhasarikabhashmani
Karnamrutani harivimsati gayanani
Seshadrisekhara vibho tava suprabhatam

Tantriprakarsha madhurasvanayavipanchi
Gayatyantantamcharitratamambujakshi
Uthapya rama narathapuranidrakale
Seshadrisekhara vibho tava suprabhatam

Surabhirvrsabhasya gosvaminam
Tamasam sthitirasim sravantinam
Tatatam niyatamakalankabimbam
Seshadrisekhara vibho tava suprabhatam

Kamalakuchelasatkasthurikapatita
Nandanavanasamudbhuta sugandhavata
Nityapramoda janita srivenkatesa
Seshadrisekhara vibho tava suprabhatam

Bhringaravali chalita chumbita chakorabandho
Gita shravana mudita hridaya kamalanatha
Kalyanaguna shilavatam kalyana
Seshadrisekhara vibho tava suprabhatam

Sriman abhishta varada srivenkatesa
Brahmadi vandita padasravanadi kirtana
Seshadrisekhara vibho tava suprabhatam
(Full 29 verses rendered as the most commonly chanted morning verses...)

Sri Padmanabha Purushottama Vasudeva
Vaikuntha Madhava Janardana Chakrapane
Srivatsa chihna saranagata parijata
Srisaila natha kripaya tava suprabhatam

Kandarpa darpa hara sundara divya murte
Kanta kuchamburuha kutmala lola drishte
Kalyana nirmala gunakara divya kirte
Srivenkatesa harive tava suprabhatam

Minakrute kamathakola nrusimha varnin
Svamin parasvatha tapodhana ramachandra
Sesamsa rama yadunandana kalkirupa
Srivenkatesa harive tava suprabhatam

Ela lavanga ghanasara sugandhi tirtham
Divyam viyat sariti hemaghatesu purnam
Dhrutvadya madhava nidhaya tavasu suprabhatam
Srivenkatesa harive tava suprabhatam

Bhasvan udetya vimalani sasamsi lokam
Sarvam prakasayati visvamanoharanam
Vandaru loka nikarais tvayam vandyamanah
Srivenkatesa harive tava suprabhatam

Srinivasa Govinda Sri Venkatesa Govinda
Bhaktavatsala Govinda Bhagavatapriya Govinda
Nityakalyana Govinda Neerajanabha Govinda
Govinda Hari Govinda Gokulanandana Govinda''',
      translations: {
        'en': 'The Suprabhatam is a collection of hymns recited early morning to awaken the deity in Hinduism.',
        'te': 'సుప్రభాతం ఉదయాన్నే భగవంతుని మేల్కొల్పడానికి పఠించే శ్లోకాల సమూహం.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 1200,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'vishnu', 'venkateswara', 'morning'],
      source: 'Prativadi Bhayankaram Anna',
      chantCount: 0,
      favouriteCount: 0,
    ),

    'stotram_kanakadhara': const SlokaModel(
      id: 'stotram_kanakadhara',
      title: {'en': 'Kanakadhara Stotram', 'te': 'కనకధార స్తోత్రం'},
      deity: 'Lakshmi',
      deityCategory: 'devi',
      type: 'stotram',
      sanskrit: 'కనకధార స్తోత్రం',
      transliteration: '''Angam hare pulaka bhooshanamasrayantee
Bhringanga neva mukulabharanam tamalam
Angeekritakhila vibhutirapanga leela
Mangalyadasthu mama mangala devatayah

Mugdhaa muhurvidadhatee vadane muraare
Prematrapapranihitaani gatagataani
Maala dhrishormadhukareeva mahotpale yaa
Saa may shriyam dishathu saagara sambhavaayaah

Ameelitaaksha madhigamya mudaa mukundam
Aanandakandamanimeshamanangatantram
Avekekara sthititha kaninika pashyanti
Bhutirbhavetu mama bhujagashayanangane

Baahvantare madhujitah shritakaustubhe yaa
Haaraavaleeva harineelamayee vibhaati
Kaamapradaa bhagavato api kataaksha maalaa
Kalyaanamaavahatu me kamalaalayaayaah

Kaalaambudaali lalitorasi kaitabhaare
Dhaaraadhare sphurati yaa tadidanganeva
Maatuh samasta jagataam mahaneeya moortih
Bhadraani me dishatu bhaargava nandanayaah

Praaptam padam prathamatah khalu yat prabhaavaat
Maangalyabhaaji madhumathini manmathena
Mayyapatet tahi kataaksha tiraskarinee
Saa me dishatu shivam saagara nandini

Vishvaamarendra padavibhrama daanadaksham
Aananda heturadhikam muravidvishopi
Eshannishidatu mayi kshanamardhameeksha
Nindeeverodara sahodaramindiraayaah

Ishta vishishtamatayopi yayaa dayaardra
Drishtyaa trivishtapa padam sulabham labhante
Drishtih prahrushta kamalodara deeptirishtam
Pushtim krishishta mama pushkaravishtaraayaah

Dadyaddayaanupavano dravinaambudhaaraam
Asminnakinchana vihangashishau vishanne
Dushkarmagharmamapaneeya chiraaya dooram
Naaraayana pranayinee nayanaambuvaahah

Geerdevateti garudadhvaja sundareeti
Shaakambhareeti shashishekhara vallabheti
Srushti sthiti pralaya kelishu samsthitaayai
Tasyai namas tribhuvanaika gurostarunyai

Shrutyai namostu shubhakarma phalaprasootyai
Ratyai namostu ramaneeya gunaarnavaayai
Shaktyai namostu shatapatraniketanaayai
Pushtyai namostu purushottama vallabhaayai

Namostu naaleekanibhaananaayai
Namostu dugdhodadhijanmabhoomyai
Namostu somaamrita sodarayaai
Namostu naaraayana vallabhaayai

Namostu hemaambujapeethikaayai
Namostu bhoomandala naayikaayai
Namostu devaadi dayaaparaayai
Namostu shaarngaayudha vallabhaayai

Namostu devyai bhrigunandanaayai
Namostu vishnorurasi sthitaayai
Namostu lakshmyai kamalaalayaayai
Namostu daamodara vallabhaayai

Namo kamalaananayai
Namo kamalaakshinyai
Namo kamalaasanayai
Namo kamalaalayayai

Sampatkaraani sakalendriya nandanaani
Saamraajya daana vibhavaani saroruhaakshi
Tvad vandanaani duritaharanodyataani
Maameva maataranisham kalayantu maanye

Yatkaatakshasamupasana vidhih
Sevakasya sakalartha sampadah
Santanoti vachanangamanasai
Tvam murari hridayeshwarim bhaje

Sarasijanilye sarojahaste
Dhavalataraamshuka gandhamaalyashobhe
Bhagavati harivallabhe manojne
Tribhuvanabhootikari praseedamahyam

Digghastibhih kanaka kumbha mukhaavasrushta
Svarvaahinee vimala chaaru jalaaplutaangeem
Praatarnamaami jagataam jananeemashesha
Lokaadhinaatha grhineem amrutaabdhi putreem

Kamale kamalaaksha vallabhe tvam
Karunaapooratarangitair apaangaih
Avalokaya maamakinchanaanaam
Prathamam paatramakrutrimam dayaayaah

Stuvanti ye stutibhirameebhiranvaham
Trayeemayeem tribhuvanamaataram ramaam
Gunaadhikaa guruturabhaagyabhaaginah
Bhavanti te bhuvi budhabhaavitaashayaah''',
      translations: {
        'en': 'A prayer to Goddess Lakshmi for shower of wealth, originally sung by Adi Shankaracharya.',
        'te': 'ఆది శంకరాచార్యులచే రచించబడిన కనకధార స్తోత్రం.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 420,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'lakshmi', 'wealth', 'shankaracharya'],
      source: 'Adi Shankaracharya',
      chantCount: 0,
      favouriteCount: 0,
    ),

    'stotram_lakshmi_ashtakam': const SlokaModel(
      id: 'stotram_lakshmi_ashtakam',
      title: {'en': 'Lakshmi Ashtakam', 'te': 'లక్ష్మీ అష్టకం'},
      deity: 'Lakshmi',
      deityCategory: 'devi',
      type: 'stotram',
      sanskrit: 'లక్ష్మీ అష్టకం',
      transliteration: '''Namastestu Mahamaye Sree peethe sura poojite
Shankha chakra gada haste Maha Lakshmi Namostute

Namaste garudarudhe kolaasura bhayankari
Sarva paapa hare devi Maha Lakshmi Namostute

Sarvajne sarva varade sarva dushta bhayankari
Sarva dukha hare devi Maha Lakshmi Namostute

Siddhi buddhi prade devi bhukti mukti pradayini
Mantra moorte sada devi Maha Lakshmi Namostute

Aadyanta rahite devi aadhya shakti maheshwari
Yogaje yoga sambhoote Maha Lakshmi Namostute

Sthoola sookshme maha raudre maha shakti mahodari
Maha paapa hare devi Maha Lakshmi Namostute

Padmaasana sthite devi para brahma svaroopini
Parameshi jaganmaatar Maha Lakshmi Namostute

Shvetaambara dhare devi naanaalankaara bhooshite
Jagatsthite jaganmaatar Maha Lakshmi Namostute

Maha Lakshmyashtakam stotram yah pathed bhakti maan narah
Sarva siddhim avaapnoti raajyam praapnoti sarvadaa''',
      translations: {
        'en': 'The Lakshmi Ashtakam is a eight-verse prayer dedicated to Goddess Mahalakshmi, the deity of wealth, fortune, and prosperity.',
        'te': 'లక్ష్మీ అష్టకం అష్ట ఐశ్వర్యాల దేవత అయిన మహాలక్ష్మికి అంకితం చేయబడిన ఎనిమిది శ్లోకాల ప్రార్థన.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 180,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'lakshmi', 'prosperity'],
      source: 'Padma Purana',
      chantCount: 0,
      favouriteCount: 0,
    ),

    'stotram_hanuman_stotram': const SlokaModel(
      id: 'stotram_hanuman_stotram',
      title: {'en': 'Hanuman Stotram', 'te': 'హనుమాన్ స్తోత్రం'},
      deity: 'Hanuman',
      deityCategory: 'hanuman',
      type: 'stotram',
      sanskrit: 'హనుమాన్ స్తోత్రం',
      transliteration: '''Manojavam Maruta Tulya Vegam
Jitendriyam Buddhimatam Varishtam
Vatatmajam Vanarayutha Mukhyam
Sri Rama Dutam Saranam Prapadye

Namostu Ramaya Salakshmanaya
Devyai Ca Tasyai Janakatmajayai
Namostu Rudrendra Yamanilebhyo
Namostu Candrarka Marud Ganebhyah

Anjaneyam Atipatalananam
Kanchanadri Kamaniya Vigraham
Parijata Tarumula Vasinam
Bhavayami Pavamana Nandanam

Yatra Yatra Raghunatha Kirtanam
Tatra Tatra Krita Mastakanjalim
Bashpavari Paripurna Lochanam
Marutim Namata Rakshasantakam''',
      translations: {
        'en': 'Powerful Hanuman Stotram for courage, intelligence and devotion to Lord Rama.',
        'te': 'శ్రీ రాముని పట్ల ధైర్యం, బుద్ధి మరియు భక్తికి శక్తివంతమైన హనుమాన్ స్తోత్రం.',
      },
      wordByWord: [],
      explanation: {},
      audioDurationSeconds: 120,
      relatedTemples: [],
      relatedSlokas: [],
      tags: ['stotram', 'hanuman', 'courage'],
      source: 'Traditional',
      chantCount: 0,
      favouriteCount: 0,
    ),
  };

  static final Map<String, List<RepresentativeName>> sahasranamaNames = {
    'sahasranama_vishnu': const [
      RepresentativeName(
          sanskrit: 'विश्वं (Viśvam)',
          englishMeaning: 'The Universe itself',
          teluguMeaning: 'జగత్తు తానే అయినవాడు'),
      RepresentativeName(
          sanskrit: 'विष्णुः (Viṣṇuḥ)',
          englishMeaning: 'The All-Pervading One',
          teluguMeaning: 'సర్వత్రా వ్యాపించి యుండువాడు'),
      RepresentativeName(
          sanskrit: 'वषट्कारः (Vaṣaṭkāraḥ)',
          englishMeaning: 'He who is invoked in sacrifice',
          teluguMeaning: 'యజ్ఞ స్వరూపుడు'),
      RepresentativeName(
          sanskrit: 'भूतभव्यभवत्प्रभुः (Bhūtabhavyabhavatprabhuḥ)',
          englishMeaning: 'Lord of Past, Present, and Future',
          teluguMeaning: 'త్రికాలములకు ప్రభువైనవాడు'),
      RepresentativeName(
          sanskrit: 'भूतकृत् (Bhūtakṛt)',
          englishMeaning: 'The Creator of all beings',
          teluguMeaning: 'సర్వ భూతములను సృష్టించినవాడు'),
      RepresentativeName(
          sanskrit: 'भूतभृत् (Bhūtabhṛt)',
          englishMeaning: 'The Sustainer of the cosmos',
          teluguMeaning: 'సృష్టిని భరించి పోషించువాడు'),
      RepresentativeName(
          sanskrit: 'भावः (Bhāvaḥ)',
          englishMeaning: 'He who exists eternally',
          teluguMeaning: 'నిత్య సత్యమైనవాడు'),
      RepresentativeName(
          sanskrit: 'भूतात्मा (Bhūtātmā)',
          englishMeaning: 'The inner soul of all beings',
          teluguMeaning: 'సకల జీవుల అంతరాత్మ'),
      RepresentativeName(
          sanskrit: 'भूतभावनः (Bhūtabhāvanaḥ)',
          englishMeaning: 'He who causes all to grow',
          teluguMeaning: 'జీవుల అభివృద్ధికి కారణమైనవాడు'),
      RepresentativeName(
          sanskrit: 'पूतात्मा (Pūtātmā)',
          englishMeaning: 'The Pure Self',
          teluguMeaning: 'పరిశుద్ధమైన ఆత్మ రూపుడు'),
    ],
    'sahasranama_lalitha': const [
      RepresentativeName(
          sanskrit: 'श्रीमत्ता (Śrīmātā)',
          englishMeaning: 'The Sacred Mother',
          teluguMeaning: 'పూజ్యురాలైన దివ్య మాత'),
      RepresentativeName(
          sanskrit: 'श्रीमहाराज्ञी (Śrīmahārājñī)',
          englishMeaning: 'The Great Empress',
          teluguMeaning: 'విశ్వ సామ్రాజ్ఞి'),
      RepresentativeName(
          sanskrit: 'श्रीमत्सिंहासनेश्वरी (Śrīmatsihmāsaneśvarī)',
          englishMeaning: 'Ruler of the Lion Throne',
          teluguMeaning: 'సింహాసనాధీశ్వరి'),
      RepresentativeName(
          sanskrit: 'चिदग्निकुण्डसम्भूता (Cidagnikuṇḍasambhūtā)',
          englishMeaning: 'Born from Consciousness Fire',
          teluguMeaning: 'చిదగ్నికుండము నుండి ఆవిర్భవించినది'),
      RepresentativeName(
          sanskrit: 'देवकार्यसमुद्यता (Devakāryasamudyatā)',
          englishMeaning: 'Manifested for Gods\' work',
          teluguMeaning: 'దేవకార్యములు నెరవేర్చుటకు పూనుకొనినది'),
      RepresentativeName(
          sanskrit: 'उद्यद्भानुसहस्राभा (Udyadbhānusahasrābhā)',
          englishMeaning: 'Radiant as Thousand Suns',
          teluguMeaning: 'వేయి సూర్యుల తేజస్సు కలది'),
      RepresentativeName(
          sanskrit: 'चतुर्बाहुसमन्विता (Caturbāhusamanvitā)',
          englishMeaning: 'Adorned with Four Arms',
          teluguMeaning: 'నాలుగు బాహువులు కలది'),
      RepresentativeName(
          sanskrit: 'रागस्वरूपपाशाढ्या (Rāgasvarūpapāśāḍhyā)',
          englishMeaning: 'Holding the noose of love',
          teluguMeaning: 'రాగ స్వరూపమైన పాశము ధరించినది'),
      RepresentativeName(
          sanskrit: 'क्रोधकाराङ्कुशोज्ज्वला (Krodhākārāṅkuśojjvalā)',
          englishMeaning: 'Holding the goad of control',
          teluguMeaning: 'క్రోధాకారమైన అంకుశముతో శోభిల్లునది'),
      RepresentativeName(
          sanskrit: 'मनोरूपेक्षुकोदण्डा (Manorūpekṣukodaṇḍā)',
          englishMeaning: 'With sugarcane bow of mind',
          teluguMeaning: 'మనస్సు అను చెరకు విల్లు ధరించినది'),
    ],
    'sahasranama_shiva': const [
      RepresentativeName(
          sanskrit: 'स्थिरः (Sthiraḥ)',
          englishMeaning: 'The Steady One',
          teluguMeaning: 'ఎల్లప్పుడూ నిలకడగా ఉండువాడు'),
      RepresentativeName(
          sanskrit: 'स्थाणुः (Sthāṇuḥ)',
          englishMeaning: 'The Changeless Pillar',
          teluguMeaning: 'మార్పులేని స్తంభ రూపము'),
      RepresentativeName(
          sanskrit: 'प्रभुः (Prabhuḥ)',
          englishMeaning: 'The Almighty Lord',
          teluguMeaning: 'సమర్థుడైన యజమాని'),
      RepresentativeName(
          sanskrit: 'भीमः (Bhīmaḥ)',
          englishMeaning: 'The Tremendous One',
          teluguMeaning: 'భయంకరుడు (దుష్టులకు)'),
      RepresentativeName(
          sanskrit: 'प्रवरः (Pravaraḥ)',
          englishMeaning: 'The Most Excellent',
          teluguMeaning: 'ఉత్తములలో ఉత్తముడు'),
      RepresentativeName(
          sanskrit: 'वरदः (Varadoḥ)',
          englishMeaning: 'Bestower of blessings',
          teluguMeaning: 'కోరిన వరములను ఇచ్చువాడు'),
      RepresentativeName(
          sanskrit: 'वरः (Varaḥ)',
          englishMeaning: 'The Auspicious Choice',
          teluguMeaning: 'శ్రేష్ఠుడైనవాడు'),
      RepresentativeName(
          sanskrit: 'सर्वात्मा (Sarvātmā)',
          englishMeaning: 'The soul of all creation',
          teluguMeaning: 'సర్వులయందు అంతర్యామిగా ఉండువాడు'),
      RepresentativeName(
          sanskrit: 'सर्वविख्याततः (Sarvavikhyātaḥ)',
          englishMeaning: 'Famous everywhere',
          teluguMeaning: 'విశ్వమంతటా కీర్తింపబడువాడు'),
      RepresentativeName(
          sanskrit: 'सर्वः (Sarvaḥ)',
          englishMeaning: 'He who is everything',
          teluguMeaning: 'తానే సమస్తమూ అయినవాడు'),
    ],
    'sahasranama_durga': const [
      RepresentativeName(
          sanskrit: 'दुर्गा (Durgā)',
          englishMeaning: 'The Impenetrable Protector',
          teluguMeaning: 'దుఃఖములనుండి రక్షించునది'),
      RepresentativeName(
          sanskrit: 'दुर्गार्तिशमनी (Durgārtiśamanī)',
          englishMeaning: 'Remover of distress',
          teluguMeaning: 'కష్టాలను శమింపజేయు దేవి'),
      RepresentativeName(
          sanskrit: 'दुर्गमा (Durgamā)',
          englishMeaning: 'Difficult to attain',
          teluguMeaning: 'సులభముగా లభించనిది'),
      RepresentativeName(
          sanskrit: 'दुर्गसाधिनी (Durgasādhinī)',
          englishMeaning: 'Achiever of hard tasks',
          teluguMeaning: 'దుష్కర కార్యములను సాధించునది'),
      RepresentativeName(
          sanskrit: 'दुर्गनाशिनी (Durganāśinī)',
          englishMeaning: 'Destroyer of obstacles',
          teluguMeaning: 'అడ్డంకులను నాశనము చేయునది'),
      RepresentativeName(
          sanskrit: 'दुःखापहा (Duḥkhāpahā)',
          englishMeaning: 'Banisher of grief',
          teluguMeaning: 'దుఃఖమును పోగొట్టునది'),
      RepresentativeName(
          sanskrit: 'सर्वपापप्रणाशिनी (Sarvapāpapraṇāśinī)',
          englishMeaning: 'Destroyer of all sins',
          teluguMeaning: 'సమస్త పాపములను దహించివేయునది'),
      RepresentativeName(
          sanskrit: 'महादेवी (Mahādevī)',
          englishMeaning: 'The Great Goddess',
          teluguMeaning: 'పరమ పూజ్యురాలైన దేవి'),
      RepresentativeName(
          sanskrit: 'महेशानी (Maheśānī)',
          englishMeaning: 'The Queen of Shiva',
          teluguMeaning: 'మహేశ్వరుని అర్ధాంగి'),
      RepresentativeName(
          sanskrit: 'महाशक्तिः (Mahāśaktiḥ)',
          englishMeaning: 'The Supreme Energy',
          teluguMeaning: 'విశ్వశక్తి స్వరూపిణి'),
    ],
  };
}
