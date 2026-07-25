import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';

class ScriptureStatsHelper {
  static int getChapterCount(String id) {
    switch (id) {
      case 'scripture_01_bhagavad_gita':
        return 18;
      case 'scripture_02_ramayana':
        return 7;
      case 'scripture_03_mahabharata':
        return 18;
      case 'scripture_shiva_purana':
        return 7;
      default:
        return 0;
    }
  }

  static String getChapterUnit(String id, String lang) {
    final isTe = lang == 'te';
    final isHi = lang == 'hi';
    switch (id) {
      case 'scripture_02_ramayana':
        return isTe
            ? 'కాండాలు'
            : isHi
                ? 'कांड'
                : 'Kandas';
      case 'scripture_03_mahabharata':
        return isTe
            ? 'పర్వాలు'
            : isHi
                ? 'पर्व'
                : 'Parvas';
      case 'scripture_shiva_purana':
        return isTe
            ? 'సంహితలు'
            : isHi
                ? 'संहिता'
                : 'Samhitas';
      default:
        return isTe
            ? 'పాఠాలు'
            : isHi
                ? 'पाठ'
                : 'Lessons';
    }
  }

  static int getVerseCount(String id) {
    switch (id) {
      case 'scripture_01_bhagavad_gita':
        return 700;
      case 'scripture_02_ramayana':
        return 24000;
      case 'scripture_03_mahabharata':
        return 100000;
      case 'scripture_shiva_purana':
        return 24000;
      default:
        return 0;
    }
  }

  static String getKeyTeachings(String id, String lang) {
    final isTe = lang == 'te';
    final isHi = lang == 'hi';
    switch (id) {
      case 'scripture_01_bhagavad_gita':
        if (isTe) {
          return "• ఆత్మ అమరమైనది, దాని గురించి శోకించడం వ్యర్థం.\n• ఫలితంపై ఆసక్తి లేకుండా కర్తవ్యాన్ని నిర్వహించాలి (నిష్కామ కర్మ).\n• భగవంతుని యందు సంపూర్ణ శరణాగతి ముక్తిని ప్రసాదిస్తుంది.\n• జ్ఞానం, భక్తి, కర్మ మార్గాల ద్వారా పరమాత్మను చేరవచ్చు.";
        } else if (isHi) {
          return "• आत्मा अमर है, शरीर नश्वर है।\n• फल की इच्छा के बिना कर्तव्य कर्म करना चाहिए (निष्काम कर्म)।\n• ईश्वर के प्रति पूर्ण समर्पण ही परम शांति और मोक्ष का मार्ग है।\n• ज्ञान, भक्ति और कर्म योग के द्वारा परमात्मा की प्राप्ति संभव है।";
        } else {
          return "• The soul is eternal, unborn, and indestructible.\n• Perform your prescribed duty without attachment to the fruits of action (Nishkama Karma).\n• Complete surrender to the Divine (Sharanagati) leads to liberation and peace.\n• Realize God through the paths of Devotion (Bhakti), Knowledge (Jnana), and Action (Karma).";
        }
      case 'scripture_02_ramayana':
        if (isTe) {
          return "• సత్యం, ధర్మాలను ఎట్టి పరిస్థితుల్లోనూ వదిలిపెట్టకూడదు.\n• ఆదర్శవంతమైన పితృభక్తి, సోదర ప్రేమ, భార్యాభర్తల సంబంధం.\n• అహంకారం మరియు అధర్మం నాశనానికి దారితీస్తాయి.\n• భగవంతుని లీలల ద్వారా ఆదర్శ మానవత్వాన్ని నేర్చుకోవడం.";
        } else if (isHi) {
          return "• सत्य और धर्म का पालन हर परिस्थिति में करना चाहिए।\n• आदर्श पारिवारिक मूल्य जैसे पितृभक्ति, भ्रातृप्रेम और पातिव्रत्य धर्म।\n• अहंकार और अधर्म अंततः विनाश का कारण बनते हैं।\n• मर्यादा पुरुषोत्तम राम के चरित्र से आदर्श जीवन की सीख.";
        } else {
          return "• Adhere to truth (Satya) and righteousness (Dharma) at all costs.\n• Set ideals for family relationships, filial piety, sibling loyalty, and marital devotion.\n• Arrogance, lust, and unrighteousness lead to ultimate destruction.\n• Embrace the values of duty, sacrifice, and ideal leadership exemplified by Lord Rama.";
        }
      case 'scripture_03_mahabharata':
        if (isTe) {
          return "• ధర్మం అత్యంత సూక్ష్మమైనది, వివేకంతో ఆచరించాలి.\n• ప్రతి చర్యకు తగిన ఫలితం ఉంటుంది (కర్మ సిద్ధాంతం).\n• చివరకు ధర్మమే జయిస్తుంది, అధర్మం నాశనమవుతుంది.\n• నిస్వార్థ సేవ మరియు దైవ నిర్ణయంపై విశ్వాసం.";
        } else if (isHi) {
          return "• धर्म अत्यंत सूक्ष्म और जटिल है, उसे विवेक से समझना चाहिए।\n• प्रत्येक कर्म का फल अवश्य मिलता है (कर्म का सिद्धांत)।\n• सत्य और धर्म की ही अंत में विजय होती है, अधर्म का नाश निश्चित है।\n• निःस्वार्थ कर्तव्य और ईश्वर की इच्छा पर अटूट विश्वास.";
        } else {
          return "• Dharma is subtle and complex; it must be discerned with wisdom in every crisis.\n• Every individual action has inescapable consequences (Law of Karma).\n• Righteousness (Dharma) stands victorious in the end, while unrighteousness collapses.\n• Selfless duty, devotion, and faith in the Divine cosmic plan are paramount.";
        }
      case 'scripture_shiva_purana':
        if (isTe) {
          return "• శివుని మహిమ మరియు సృష్టి, స్థితి, లయ కారకత్వం.\n• పంచాక్షరి మంత్రం (ఓం నమః శివాయ) జపం యొక్క దివ్య శక్తి.\n• నిశ్చలమైన భక్తి మరియు శివపూజ ద్వారా పాప విముక్తి.\n• శరణాగతి ద్వారా లౌకిక క్షేమం మరియు మోక్ష ప్రాప్తి.";
        } else if (isHi) {
          return "• भगवान शिव की महिमा और उनके परम कल्याणकारी रूप की उपासना।\n• पंचाक्षर मंत्र (ॐ नमः शिवाय) के जप की दिव्य शक्ति।\n• निष्कपट भक्ति और शिव आराधना से सभी पापों से मुक्ति।\n• शिव के चरणों में आत्मसमर्पण से परम शांति और मोक्ष.";
        } else {
          return "• The supreme glory, forms, and cosmic play (Lila) of Lord Shiva.\n• The chanting power and spiritual significance of the Panchakshara Mantra (Om Namah Shivaya).\n• Sincere devotion, worship, and meditation dissolve all negative karma.\n• Total surrender to Shiva grants both protection in the world and ultimate liberation.";
        }
      default:
        return "";
    }
  }
}

class ScriptureDetailScreen extends ConsumerWidget {
  final String scriptureId;

  const ScriptureDetailScreen({
    super.key,
    required this.scriptureId,
  });

  Widget _constrained(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final scriptureAsync = ref.watch(scriptureDetailProvider(scriptureId));
    final chaptersAsync = ref.watch(scriptureChaptersProvider(scriptureId));
    final favScriptures = ref.watch(favouriteScripturesProvider);
    final isFavorited = favScriptures.contains(scriptureId);

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: scriptureAsync.when(
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
            error: (err, st) => Center(
              child: Text(
                'Error loading scripture details: $err',
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
            data: (scripture) {
              if (scripture == null) {
                return const Center(
                  child: Text(
                    'Scripture not found.',
                    style: TextStyle(color: Colors.white),
                  ),
                );
              }

              final totalCh = scripture.totalChapters > 0
                  ? scripture.totalChapters
                  : ScriptureStatsHelper.getChapterCount(scriptureId);
              final chUnit =
                  ScriptureStatsHelper.getChapterUnit(scriptureId, lang);
              final totalV = scripture.estimatedVerses > 0
                  ? scripture.estimatedVerses
                  : ScriptureStatsHelper.getVerseCount(scriptureId);
              final teachings = scripture.localizedKeyTeachings(lang).isNotEmpty
                  ? scripture.localizedKeyTeachings(lang)
                  : ScriptureStatsHelper.getKeyTeachings(scriptureId, lang);

              return CustomScrollView(
                slivers: [
                  // ── Hero Banner ──────────────────────────────────────────
                  SliverToBoxAdapter(
                    child: _buildHero(context, scripture.image, isFavorited,
                        scriptureId, ref),
                  ),

                  // ── Scrollable Details ───────────────────────────────────
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Title in Gold Accent
                        _constrained(
                          Text(
                            scripture.localizedTitle(lang).toUpperCase(),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.cinzel(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldLight,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Subtitle / Short Description
                        _constrained(
                          Text(
                            scripture.localizedSubtitle(lang),
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.warmGray,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Quick Info Chips
                        _constrained(
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _buildChip('$totalCh $chUnit'),
                              _buildChip('$totalV Verses'),
                              _buildChip('Sanskrit'),
                              _buildChip('Telugu/English'),
                              if (scripture.localizedAuthor(lang).isNotEmpty)
                                _buildChip(scripture.localizedAuthor(lang)),
                              if (scripture.localizedPeriod(lang).isNotEmpty)
                                _buildChip(scripture.localizedPeriod(lang)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Thin Gold Divider
                        _constrained(
                          Divider(
                              color: AppColors.gold.withOpacity(0.3),
                              thickness: 0.8),
                        ),
                        const SizedBox(height: 16),

                        // About Scripture Section
                        _constrained(
                          Text(
                            lang == 'hi'
                                ? 'ग्रंथ परिचय'
                                : lang == 'te'
                                    ? 'గ్రంథ పరిచయం'
                                    : 'About Scripture',
                            style: GoogleFonts.philosopher(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.gold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        _constrained(
                          Text(
                            scripture.localizedOverview(lang),
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              color: Colors.white,
                              height: 1.6,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Thin Gold Divider
                        _constrained(
                          Divider(
                              color: AppColors.gold.withOpacity(0.3),
                              thickness: 0.8),
                        ),
                        const SizedBox(height: 16),

                        // Key Teachings Section
                        if (teachings.isNotEmpty) ...[
                          _constrained(
                            Text(
                              lang == 'hi'
                                  ? 'मुख्य शिक्षाएं'
                                  : lang == 'te'
                                      ? 'కీలక బోధనలు'
                                      : 'Key Teachings',
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          _constrained(
                            Text(
                              teachings,
                              style: GoogleFonts.inter(
                                fontSize: 13.5,
                                color: Colors.white,
                                height: 1.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Thin Gold Divider
                          _constrained(
                            Divider(
                                color: AppColors.gold.withOpacity(0.3),
                                thickness: 0.8),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Spiritual Benefits Section
                        if (scripture
                            .localizedBenefitsOfReading(lang)
                            .isNotEmpty) ...[
                          _constrained(
                            Text(
                              lang == 'te' ? 'పఠన ఫలము' : 'Benefits of Reading',
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          _constrained(
                            Text(
                              scripture.localizedBenefitsOfReading(lang),
                              style: GoogleFonts.inter(
                                fontSize: 13.5,
                                color: Colors.white,
                                height: 1.8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _constrained(
                            Divider(
                                color: AppColors.gold.withOpacity(0.3),
                                thickness: 0.8),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Historical Context Section
                        if (scripture.localizedHistoryOrigin(lang).isNotEmpty ||
                            scripture
                                .localizedHistoryBackground(lang)
                                .isNotEmpty) ...[
                          _constrained(
                            Text(
                              lang == 'te'
                                  ? 'చారిత్రక నేపథ్యం'
                                  : 'Historical Background',
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (scripture
                              .localizedHistoryOrigin(lang)
                              .isNotEmpty) ...[
                            _constrained(
                              Text(
                                scripture.localizedHistoryOrigin(lang),
                                style: GoogleFonts.inter(
                                  fontSize: 13.5,
                                  color: Colors.white,
                                  height: 1.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                          if (scripture
                              .localizedHistoryBackground(lang)
                              .isNotEmpty) ...[
                            _constrained(
                              Text(
                                scripture.localizedHistoryBackground(lang),
                                style: GoogleFonts.inter(
                                  fontSize: 13.5,
                                  color: Colors.white,
                                  height: 1.8,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                          ],
                          const SizedBox(height: 16),
                          _constrained(
                            Divider(
                                color: AppColors.gold.withOpacity(0.3),
                                thickness: 0.8),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Timeline Section
                        if (scripture.timeline.isNotEmpty) ...[
                          _constrained(
                            Text(
                              lang == 'te' ? 'కథాక్రమం' : 'Timeline & Events',
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _constrained(
                            Column(
                              children: scripture.timeline.map<Widget>((event) {
                                final titleMap = Map<String, String>.from(
                                    event['title'] ?? {});
                                final descMap = Map<String, String>.from(
                                    event['description'] ?? {});
                                final evTitle =
                                    titleMap[lang] ?? titleMap['en'] ?? '';
                                final evDesc =
                                    descMap[lang] ?? descMap['en'] ?? '';
                                final order = event['order'] ?? 0;
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: AppColors.darkCard,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: AppColors.cardBorder,
                                        width: 1.0),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CircleAvatar(
                                        radius: 14,
                                        backgroundColor:
                                            AppColors.gold.withOpacity(0.1),
                                        child: Text(
                                          '$order',
                                          style: GoogleFonts.poppins(
                                            color: AppColors.gold,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              evTitle,
                                              style: GoogleFonts.philosopher(
                                                color: AppColors.goldLight,
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              evDesc,
                                              style: GoogleFonts.inter(
                                                color: Colors.white70,
                                                fontSize: 12.5,
                                                height: 1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _constrained(
                            Divider(
                                color: AppColors.gold.withOpacity(0.3),
                                thickness: 0.8),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Key Characters Section
                        if (scripture.characters.isNotEmpty) ...[
                          _constrained(
                            Text(
                              lang == 'te'
                                  ? 'ప్రధాన పాత్రలు'
                                  : 'Key Characters',
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _constrained(
                            SizedBox(
                              height: 160,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: scripture.characters.length,
                                itemBuilder: (context, index) {
                                  final char = Map<String, dynamic>.from(
                                      scripture.characters[index]);
                                  final nameMap = Map<String, String>.from(
                                      char['name'] ?? {});
                                  final roleMap = Map<String, String>.from(
                                      char['role'] ?? {});
                                  final charName =
                                      nameMap[lang] ?? nameMap['en'] ?? '';
                                  final charRole =
                                      roleMap[lang] ?? roleMap['en'] ?? '';
                                  return Container(
                                    width: 220,
                                    margin: const EdgeInsets.only(right: 12),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppColors.darkCard,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: AppColors.cardBorder,
                                          width: 1.0),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          charName,
                                          style: GoogleFonts.philosopher(
                                            color: AppColors.gold,
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Expanded(
                                          child: Text(
                                            charRole,
                                            style: GoogleFonts.inter(
                                              color: Colors.white70,
                                              fontSize: 11.5,
                                              height: 1.4,
                                            ),
                                            maxLines: 4,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _constrained(
                            Divider(
                                color: AppColors.gold.withOpacity(0.3),
                                thickness: 0.8),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Start Reading Button
                        _constrained(
                          Center(
                            child: SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  context.push(
                                      '/scriptures/$scriptureId/chapters');
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.gold,
                                  foregroundColor: Colors.black,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 2,
                                ),
                                child: Text(
                                  lang == 'hi'
                                      ? 'पढ़ना शुरू करें'
                                      : lang == 'te'
                                          ? 'పఠనం ప్రారంభించండి'
                                          : 'START READING',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Thin Gold Divider
                        _constrained(
                          Divider(
                              color: AppColors.gold.withOpacity(0.3),
                              thickness: 0.8),
                        ),
                        const SizedBox(height: 16),

                        // Chapter List Preview Header
                        _constrained(
                          Text(
                            lang == 'hi'
                                ? 'अध्याय सूची'
                                : lang == 'te'
                                    ? 'అధ్యాయాల జాబితా'
                                    : 'Chapter List',
                            style: GoogleFonts.philosopher(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.gold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Chapter List Preview
                        _constrained(
                          chaptersAsync.when(
                            loading: () => const Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: CircularProgressIndicator(
                                    color: AppColors.primary),
                              ),
                            ),
                            error: (err, st) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Center(
                                child: Text(
                                  'Error loading chapters: $err',
                                  style:
                                      const TextStyle(color: Colors.redAccent),
                                ),
                              ),
                            ),
                            data: (chapters) {
                              if (chapters.isEmpty) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 20),
                                    child: Text(
                                      lang == 'hi'
                                          ? 'कोई अध्याय उपलब्ध नहीं है'
                                          : lang == 'te'
                                              ? 'అధ్యాయాలు లభ్యం కాలేదు'
                                              : 'No chapters available',
                                      style: const TextStyle(
                                          color: AppColors.warmGray),
                                    ),
                                  ),
                                );
                              }

                              return Column(
                                children: chapters.map((ch) {
                                  return Column(
                                    children: [
                                      ListTile(
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                vertical: 4),
                                        title: Text(
                                          '${lang == 'hi' ? 'अध्याय' : lang == 'te' ? 'అధ్యాయం' : 'Chapter'} ${ch.number}',
                                          style: GoogleFonts.poppins(
                                            color: AppColors.goldLight,
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        subtitle: Text(
                                          ch.localizedTitle(lang),
                                          style: GoogleFonts.philosopher(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        trailing: const Icon(
                                            Icons.chevron_right,
                                            color: AppColors.gold,
                                            size: 16),
                                        onTap: () {
                                          context.push(
                                              '/scriptures/$scriptureId/chapters/${ch.id}');
                                        },
                                      ),
                                      Divider(
                                          color:
                                              AppColors.gold.withOpacity(0.15),
                                          thickness: 0.8),
                                    ],
                                  );
                                }).toList(),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 100), // Extra bottom spacing
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.gold.withOpacity(0.4), width: 1.0),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 10.5,
          fontWeight: FontWeight.bold,
          color: AppColors.goldLight,
        ),
      ),
    );
  }

  /// Returns the best local hero asset for a given scriptureId
  static String _heroAsset(String scriptureId) {
    switch (scriptureId) {
      case 'scripture_01_bhagavad_gita':
        return 'assets/images/scripture_gita_new.png';
      case 'scripture_02_ramayana':
        return 'assets/images/scripture_ramayana.png';
      case 'scripture_03_mahabharata':
        return 'assets/images/scripture_mahabharata.png';
      case 'scripture_shiva_purana':
        return 'assets/images/scripture_shivapurana.png';
      default:
        return 'assets/images/hero_om_cosmic.png';
    }
  }

  Widget _buildHero(BuildContext context, String image, bool isFavorited,
      String scriptureId, WidgetRef ref) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final topPadding = MediaQuery.of(context).padding.top;
    // Always use local asset — Firestore 'image' field may be empty/URL
    final assetPath = _heroAsset(scriptureId);
    return Container(
      margin: EdgeInsets.only(
        top: topPadding + 8,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      height: isMobile ? 220 : 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              assetPath,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF1A0A00),
                      AppColors.darkCard,
                    ],
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.menu_book,
                      color: AppColors.gold, size: 64),
                ),
              ),
            ),
            // Dark gradient overlay for text readability
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.15),
                      Colors.black.withOpacity(0.75),
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
            ),
            // Back button
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    if (context.canPop())
                      context.pop();
                    else
                      context.go('/scriptures');
                  },
                ),
              ),
            ),
            // Favourite button
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    isFavorited ? Icons.favorite : Icons.favorite_border,
                    color: isFavorited ? AppColors.gold : Colors.white,
                  ),
                  onPressed: () {
                    ref
                        .read(favouriteScripturesProvider.notifier)
                        .toggle(scriptureId);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

