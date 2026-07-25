import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/scripture_model.dart';
import 'gita_lessons_data.dart';
import 'ramayana_lessons_data.dart';
import 'mahabharata_lessons_data.dart';


class ScriptureRepository {
  final FirebaseFirestore _db;

  ScriptureRepository({FirebaseFirestore? db})
      : _db = db ?? FirebaseFirestore.instance;

  CollectionReference get _col => _db.collection('scriptures');
  static final List<ScriptureModel> _scriptures = [
    // ── 1. BHAGAVAD GITA ─────────────────────────────────────────────────────
    ScriptureModel(
      id: 'scripture_01_bhagavad_gita',
      title: {
        'en': 'Bhagavad Gita',
        'hi': 'भगवद्गीता',
        'te': 'భగవద్గీత',
      },
      subtitle: {
        'en': 'The Divine Song of Lord Krishna',
        'hi': 'भगवान कृष्ण का दिव्य गीत',
        'te': 'శ్రీకృష్ణుని దివ్య గీతం',
      },
      category: 'Smriti / Epics (Mahabharata)',
      author: 'Sage Vyasa',
      language: 'Sanskrit',
      image: 'assets/images/gita_wisdom.png',
      overview: {
        'en':
            'The Bhagavad Gita is a 700-verse Hindu scripture that is part of the epic Mahabharata (chapters 23–40 of Bhishma Parva). It is a dialogue between Pandava prince Arjuna and his guide and charioteer Lord Krishna. Confronting the moral dilemma of a fratricidal war, Arjuna is counselled by Krishna to fulfill his Kshatriya (warrior) duty through selfless action (Karma Yoga), devotion (Bhakti Yoga), and knowledge (Jnana Yoga).',
        'hi':
            'श्रीमद्भगवद्गीता एक हिंदू धर्मग्रंथ है जो महाभारत का हिस्सा है। यह अर्जुन और भगवान कृष्ण के बीच का संवाद है।',
        'te':
            'భగవద్గీత మహాభారతంలోని భీష్మ పర్వములోని ఒక భాగం. ఇది కృష్ణార్జునుల మధ్య జరిగిన సంభాషణ.',
      },
      chapters: gitaLessons,
    ),

    // ── 2. ISHA UPANISHAD ────────────────────────────────────────────────────
    ScriptureModel(
      id: 'isha_upanishad',
      title: {
        'en': 'Isha Upanishad',
        'hi': 'ईशोपनिषद्',
        'te': 'ఈశావాస్యోపనిషత్తు',
      },
      subtitle: {
        'en': 'The Inner Ruler of the Universe',
        'hi': 'ब्रह्मांड के आंतरिक शासक',
        'te': 'సమస్త సృష్టిలో దైవత్వం',
      },
      category: 'Shruti / Upanishads',
      author: 'Sage Yajnavalkya (associated)',
      language: 'Sanskrit',
      image: 'assets/images/om_cosmic.png',
      overview: {
        'en':
            'The Isha Upanishad is one of the shortest and most profound of all Upanishads, consisting of just 18 verses. Forming the final chapter of the Shukla Yajurveda, it addresses the core non-dualist philosophy (Advaita) that everything in the cosmos is enveloped and inhabited by the Supreme Divine Ruler (Isha). It advocates a balanced life of action in the world while remaining detached.',
        'hi':
            'ईशोपनिषद् यजुर्वेद के चालीसवें अध्याय के रूप में संकलित है। यह अद्वैत दर्शन का मूल ग्रंथ है।',
        'te':
            'ఈశోపనిషత్తు యజుర్వేదంలోని భాగం. ఇది కేవలం 18 శ్లోకాలతో పరమాత్మ తత్త్వాన్ని బోధిస్తుంది.',
      },
      chapters: [
        ScriptureChapter(
          id: 'isha_ch_1',
          number: 1,
          title: {
            'en': 'The Sacred Verses',
            'hi': 'दिव्य श्लोक',
            'te': 'దివ్య శ్లోకాలు',
          },
          description: {
            'en':
                'The opening core verses of the Upanishad covering divinity, detached actions, and the unity of creation.',
            'hi': 'ईशोपनिषद के मूल आध्यात्मिक श्लोक।',
            'te': 'పరమాత్మ మరియు సృష్టి యొక్క ఐక్యతను తెలిపే శ్లోకాలు.',
          },
          verses: [
            ScriptureVerse(
              id: 'isha_v_1',
              number: '1',
              sanskrit:
                  'ॐ ईशावास्यमिदं सर्वं यत्किञ्च जगत्यां जगत् ।\nतेन त्यक्तेन भुञ्जीथा मा गृधः कस्यस्विद्धनम् ॥',
              transliteration:
                  'oṃ īśāvāsyamidaṃ sarvaṃ yatkiñca jagatyāṃ jagat |\ntena tyaktena bhuñjīthā mā gṛdhaḥ kasyasviddhanam ||',
              translation: {
                'en':
                    'All this, whatever moves in this moving world, is enveloped by the Lord. Enjoy it by renouncing attachment; do not covet anyone\'s wealth.',
                'hi':
                    'इस चराचर जगत् में जो कुछ भी ब्रह्माण्ड में व्याप्त है, वह सब ईश्वर द्वारा व्याप्त है। उसे आसक्ति रहित होकर उपभोग करो; किसी के धन का लोभ मत करो।',
                'te':
                    'ఈ చరాచర సృష్టిలో ఉన్నదంతా పరమాత్మ చేత వ్యాపింపబడి ఉన్నది. కావున త్యాగభావంతో అనుభవించు, ఎవరి ధనాన్ని ఆశించకు.',
              },
            ),
            ScriptureVerse(
              id: 'isha_v_2',
              number: '2',
              sanskrit:
                  'कुर्वन्नेवेह कर्माणि जिजीविषेच्छतं समाः ।\nएवं त्वयि नान्यथेतोऽस्ति न कर्म लिप्यते नरे ॥',
              transliteration:
                  'kurvanneveha karmāṇi jijīviṣecchataṃ samāḥ |\nevaṃ tvayi nānyatheto\'sti na karma lipyate nare ||',
              translation: {
                'en':
                    'By performing actions in this world, one should wish to live for a hundred years. There is no way other than this for a man whereby actions do not cling to him.',
                'hi':
                    'इस लोक में कर्तव्य कर्म करते हुए ही सौ वर्ष जीने की इच्छा करनी चाहिए। इसके अतिरिक्त तुम्हारे लिए अन्य कोई मार्ग नहीं है जिससे कर्म तुममें लिप्त न हों।',
                'te':
                    'ఈ లోకంలో కర్మలు చేస్తూనే నూరేళ్లు జీవించాలని కోరుకోవాలి. కర్మలు మనుషులకు అంటుకోకుండా ఉండటానికి ఇంతకన్నా వేరే మార్గం లేదు.',
              },
            ),
          ],
        ),
      ],
    ),

    // ── 3. RAMAYANA ──────────────────────────────────────────────────────────
    ScriptureModel(
      id: 'scripture_02_ramayana',
      title: {
        'en': 'Ramayana',
        'hi': 'रामायण',
        'te': 'రామాయణము',
      },
      subtitle: {
        'en': 'The Epic of Righteousness (Dharma)',
        'hi': 'मर्यादा पुरुषोत्तम राम की पावन गाथा',
        'te': 'ధర్మ రక్షణను బోధించే శ్రీరాముని దివ్య చరితం',
      },
      category: 'Smriti / Epics (Itihasa)',
      author: 'Sage Valmiki',
      language: 'Sanskrit',
      image: 'assets/images/temple_default.png',
      overview: {
        'en':
            'The Ramayana is an ancient Sanskrit epic composed by the Adi Kavi (First Poet) Sage Valmiki. It chronicles the life of Rama, the prince of Ayodhya and an incarnation of Lord Vishnu, his exile, the abduction of his wife Sita by the demon king Ravana, and the subsequent war. It serves as a foundational text explaining the concepts of Dharma, filial duties, and righteous leadership.',
        'hi':
            'रामायण आदि कवि वाल्मीकि द्वारा रचित संस्कृत का एक अनुपम महाकाव्य है। यह भगवान श्री राम के आदर्श जीवन, कर्तव्यपरायणता और सत्य की जीत की कथा है।',
        'te':
            'రామాయణం వాల్మీకి మహర్షి చేత రచింపబడిన ఆది కావ్యం. ఇది శ్రీరాముని జీవిత విశేషాలను, ధర్మ నిష్ఠను వివరిస్తూ మానవాళికి ఆదర్శంగా నిలిచింది.',
      },
      chapters: ramayanaLessons,
    ),

    // ── 4. MAHABHARATA ──────────────────────────────────────────────────────
    ScriptureModel(
      id: 'scripture_03_mahabharata',
      title: {
        'en': 'Mahabharata',
        'hi': 'महाभारत',
        'te': 'మహాభారతం',
      },
      subtitle: {
        'en': 'The Greatest Epic of Humanity',
        'hi': 'मानवता का सबसे महान महाकाव्य',
        'te': 'మానవాళి యొక్క అత్యంత మహత్తరమైన ఇతిహాసం',
      },
      category: 'Smriti / Epics (Itihasa)',
      author: 'Sage Vyasa',
      language: 'Sanskrit',
      image: 'assets/images/scripture_mahabharata.png',
      overview: {
        'en':
            'The Mahabharata is the longest epic poem in the world with over 100,000 verses (shlokas), composed by Sage Vyasa. It narrates the great Kurukshetra War between the Pandavas and the Kauravas, exploring complex themes of dharma, duty, justice, and morality. It contains the Bhagavad Gita, Vidura Niti, Vishnu Sahasranama, and numerous sub-stories that form the philosophical bedrock of Hindu civilization.',
        'hi':
            'महाभारत विश्व का सबसे बड़ा महाकाव्य है जिसमें एक लाख से अधिक श्लोक हैं। यह कुरुक्षेत्र युद्ध की कथा है जो धर्म, न्याय और कर्तव्य की गहन शिक्षा देती है।',
        'te':
            'మహాభారతం ప్రపంచంలోనే అతిపెద్ద ఇతిహాసం. వ్యాస మహర్షి రచించిన ఈ గ్రంథంలో 1,00,000 కు పైగా శ్లోకాలు ఉన్నాయి. ధర్మం, న్యాయం, కర్తవ్యం గురించి లోతైన బోధనలను అందిస్తుంది.',
      },
      chapters: mahabharataLessons,
    ),

    // ── 6. RIGVEDA ───────────────────────────────────────────────────────────
    ScriptureModel(
      id: 'rigveda',
      title: {
        'en': 'Rigveda',
        'hi': 'ऋग्वेद',
        'te': 'ఋగ్వేదము',
      },
      subtitle: {
        'en': 'The Oldest Sacred Book of Hymns',
        'hi': 'सनातन धर्म का आदि स्रोत और आदि वेद',
        'te': 'హిందూ ధర్మానికి మూలమైన పురాతన వేదం',
      },
      category: 'Shruti / Vedas',
      author: 'Apaurusheya (Divinely Revealed to Rishis)',
      language: 'Sanskrit (Vedic)',
      image: 'assets/images/om_cosmic.png',
      overview: {
        'en':
            'The Rigveda is the oldest of the four Vedas and one of the oldest surviving religious texts in the world. It consists of 1,028 hymns (Suktas) divided into 10 books (Mandalas). The hymns are dedicated to Vedic deities representing natural forces, such as Agni (fire), Indra (thunder), and Surya (sun), containing profound philosophical inquiries into the origin of the cosmos.',
        'hi':
            'ऋग्वेद चारों वेदों में सबसे प्राचीन वेद है। इसमें देवताओं की स्तुति के १०२८ सूक्त हैं। यह मानव जाति का प्राचीनतम लिखित ग्रंथ है।',
        'te':
            'ఋగ్వేదం నాలుగు వేదాలలో అత్యంత ప్రాచీనమైనది. ఇందులో దేవతలను స్తుతించే 1,028 సూక్తాలు ఉన్నాయి. ఇది సృష్టి ఆవిర్భావం గురించిన ఉన్నతమైన తత్త్వాన్ని కలిగి ఉంది.',
      },
      chapters: [
        ScriptureChapter(
          id: 'rigveda_m10',
          number: 10,
          title: {
            'en': 'Mandala 10 (Creation Hymns)',
            'hi': 'मण्डल १० (सृष्टि सूक्त)',
            'te': '10వ మండలము (సృష్టి ఆవిర్భావం)',
          },
          description: {
            'en':
                'Contains highly philosophical hymns including the Purusha Sukta and the Nasadiya Sukta (Hymn of Creation).',
            'hi':
                'इसमें ब्रह्मांड की रचना और मूल चेतना के विषय में नासदीय सूक्त और पुरुष सूक्त शामिल हैं।',
            'te':
                'సృష్టి ఆవిర్భావం మరియు విశ్వ పురుషుడిని వర్ణించే పురుష సూక్తం, నాసదీయ సూక్తం ఇందులో ఉన్నాయి.',
          },
          verses: [
            ScriptureVerse(
              id: 'rigveda_v_nasadiya_1',
              number: '10.129.1',
              sanskrit:
                  'नासदासीन्नो सदासीत्तदानीं नासीद्रजो नो व्योमा परो यत् ।\nकिमावरीवः कुह कस्य शर्मन्नम्भः किमासीद्गहनं गभीरम् ॥',
              transliteration:
                  'nāsadāsīn no sadāsīt tadānīṃ nāsīd rajo no vyomā paro yat |\nkimāvarīvaḥ kuha kasya śarmann ambhaḥ kimāsīd gahanaṃ gabhīram ||',
              translation: {
                'en':
                    'Then there was neither non-existence nor existence; there was no realm of air, no sky beyond it. What covered it, and where? What gave shelter? Was there water, unfathomed depth of water?',
                'hi':
                    'सृष्टि के आदि में न असत (अस्तित्वहीन) था और न सत (अस्तित्व)। न कोई वायुमण्डल था और न उससे परे आकाश। वह क्या था जिसने ढका हुआ था? और कहाँ? जल का वह अगाध गम्भीर गर्त कहाँ था?',
                'te':
                    'సృష్టికి పూర్వం శూన్యమూ లేదు, సత్యమూ లేదు. అంతరిక్షమూ లేదు, అంతకు మించిన ఆకాశమూ లేదు. ఆ స్థితిని ఆవరించినది ఏది? ఎక్కడ? ఎవరి రక్షణలో? ఆ గంభీరమైన అగాధ జలనిధి ఎక్కడుంది?',
              },
            ),
          ],
        ),
      ],
    ),

    // ── 5. PATANJALI YOGA SUTRAS ─────────────────────────────────────────────
    ScriptureModel(
      id: 'yoga_sutras',
      title: {
        'en': 'Patanjali Yoga Sutras',
        'hi': 'पतंजलि योगसूत्र',
        'te': 'పతంజलि యోగసూత్రాలు',
      },
      subtitle: {
        'en': 'The Foundation of Ashtanga Yoga',
        'hi': 'अष्टांग योग का मूल ग्रंथ',
        'te': 'అష్టాంగ యోగ సాధనా మార్గం',
      },
      category: 'Darshanas / Philosophy',
      author: 'Sage Patanjali',
      language: 'Sanskrit',
      image: 'assets/images/gita_wisdom.png',
      overview: {
        'en':
            'The Yoga Sutras of Patanjali is a classical Sanskrit text consisting of 196 aphorisms (sutras) on the theory and practice of Yoga. Compiled around 400 CE, it outlines the Eight Limbs of Yoga (Ashtanga Yoga) — Yama, Niyama, Asana, Pranayama, Pratyahara, Dharana, Dhyana, and Samadhi — detailing a systematic method to calm the mind and attain liberation.',
        'hi':
            'महर्षि पतंजलि द्वारा रचित योगसूत्र योग दर्शन का प्रामाणिक और आधारभूत ग्रंथ है। इसमें चित्तवृत्तियों को नियंत्रित कर समाधि प्राप्त करने का क्रमबद्ध निरूपण है।',
        'te':
            'పతంజలి యోగసూత్రాలు యోగ సాధనకు ప్రామాణిక గ్రంథం. 196 సూత్రాల ద్వారా మనస్సును నియంత్రించి సమాధి స్థితిని పొందే అష్టాంగ యోగ మార్గాన్ని మహర్షి పతంజలి బోధించారు.',
      },
      chapters: [
        ScriptureChapter(
          id: 'yoga_samadhi',
          number: 1,
          title: {
            'en': 'Samadhi Pada (On Contemplation)',
            'hi': 'समाधिपाद',
            'te': 'సమాధి పాదము',
          },
          description: {
            'en':
                'Defines Yoga as the cessation of the modifications of the mind and outlines the path to contemplation.',
            'hi':
                'योग की परिभाषा, चित्त की वृत्तियाँ और समाधि के भेदों का विवेचन।',
            'te':
                'యోగం అనగానేమి, మనస్సు యొక్క వృత్తులు మరియు సమాధి రకాల వివరణ.',
          },
          verses: [
            ScriptureVerse(
              id: 'yoga_v_1_2',
              number: '1.2',
              sanskrit: 'योगश्चित्तवृत्तिनिरोधः ॥',
              transliteration: 'yogaś citta-vṛtti-nirodhaḥ ||',
              translation: {
                'en':
                    'Yoga is the restraint of the modifications of the mind-stuff.',
                'hi':
                    'चित्त की वृत्तियों (विचारों के प्रवाह) का रुक जाना ही योग है।',
                'te': 'మనస్సు యొక్క ఆలోచనల అలలను/వృత్తులను నిరోధించడమే యోగము.',
              },
            ),
            ScriptureVerse(
              id: 'yoga_v_1_3',
              number: '1.3',
              sanskrit: 'तदा द्रष्टुः स्वरूपेऽवस्थानम् ॥',
              transliteration: 'tadā draṣṭuḥ svarūpe-\'vasthānam ||',
              translation: {
                'en': 'Then the Seer abides in his own true nature.',
                'hi':
                    'तब द्रष्टा (आत्मा) अपने वास्तविक स्वरूप में प्रतिष्ठित हो जाता है।',
                'te': 'అప్పుడు ఆత్మ తన స్వస్వరూపంలో నిలిచి ఉంటుంది.',
              },
            ),
          ],
        ),
      ],
    ),
  ];

  static List<ScriptureModel> get staticScriptures => _scriptures;

  Future<List<ScriptureModel>> getAllScriptures() async {
    try {
      final snap = await _col.orderBy('title.en').get();
      if (snap.docs.isNotEmpty) {
        return snap.docs
            .map((doc) => ScriptureModel.fromFirestore(doc))
            .toList();
      }
    } catch (_) {
      // Firestore unavailable — fall back to static data
    }
    return List<ScriptureModel>.from(_scriptures);
  }

  Future<ScriptureModel?> getScriptureById(String id) async {
    try {
      final doc = await _col.doc(id).get();
      if (doc.exists) {
        return ScriptureModel.fromFirestore(doc);
      }
    } catch (_) {
      // Firestore unavailable — fall back to static data
    }
    // Fallback: search the static list
    for (final s in _scriptures) {
      if (s.id == id) return s;
    }
    return null;
  }

  Future<List<ScriptureChapter>> getChapters(String scriptureId) async {
    try {
      final snap = await _col
          .doc(scriptureId)
          .collection('chapters')
          .orderBy('number')
          .get();
      if (snap.docs.isNotEmpty) {
        return snap.docs
            .map((doc) => ScriptureChapter.fromFirestore(doc))
            .toList();
      }
    } catch (_) {
      // Firestore unavailable — fall back to static data
    }
    // Fallback: return chapters from the static scripture entry
    for (final s in _scriptures) {
      if (s.id == scriptureId) return s.chapters;
    }
    return [];
  }
}
