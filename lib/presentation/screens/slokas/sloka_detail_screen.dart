import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/sloka_image_helper.dart';
import '../../../data/models/sloka_model.dart';
import '../../../data/repositories/local_devotional_data.dart';
import '../../providers/app_providers.dart';
import '../../widgets/deity_chip.dart';
import '../../widgets/om_divider.dart';
import '../../widgets/animations/premium_animations.dart';
import '../../widgets/animations/ambient_particles.dart';

final _slokaDetailProvider =
    FutureProvider.family<SlokaModel?, String>((ref, id) async {
  final repo = ref.read(slokaRepositoryProvider);
  return repo.getSlokaById(id);
});

class SlokaDetailScreen extends ConsumerWidget {
  final String slokaId;
  const SlokaDetailScreen({super.key, required this.slokaId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Consumer(
      builder: (context, ref, _) {
        final slokaAsync = ref.watch(_slokaDetailProvider(slokaId));
        final lang = ref.watch(languageProvider);

        return slokaAsync.when(
          loading: () => const Scaffold(
            backgroundColor: Colors.black,
            body:
                Center(child: CircularProgressIndicator(color: AppColors.gold)),
          ),
          error: (e, _) => Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () {
                  if (context.canPop())
                    context.pop();
                  else
                    context.go('/slokas');
                },
              ),
            ),
            body: Center(
              child: Text(
                'Error: $e',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          data: (sloka) {
            if (sloka == null) {
              return Scaffold(
                backgroundColor: Colors.black,
                appBar: AppBar(
                  backgroundColor: Colors.black,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      if (context.canPop())
                        context.pop();
                      else
                        context.go('/slokas');
                    },
                  ),
                ),
                body: const Center(
                  child: Text(
                    'Content not found',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              );
            }
            return _SlokaDetailContent(sloka: sloka, lang: lang);
          },
        );
      },
    );
  }
}

class _SlokaDetailContent extends ConsumerStatefulWidget {
  final SlokaModel sloka;
  final String lang;

  const _SlokaDetailContent({required this.sloka, required this.lang});

  @override
  ConsumerState<_SlokaDetailContent> createState() =>
      _SlokaDetailContentState();
}

class _SlokaDetailContentState extends ConsumerState<_SlokaDetailContent> {
  late String _selectedLang;
  bool _showTransliteration = true;
  bool _isCardFlipped = false;
  int _sessionChants = 0;
  final Map<int, bool> _expandedAccordions = {0: true, 1: false, 2: false};

  @override
  void initState() {
    super.initState();
    _selectedLang = 'en';
  }

  String _label(String key) {
    const labels = {
      'mantra_text': {
        'te': 'మూల శ్లోకము / మంత్రము',
        'hi': 'मूल श्लोक / मंत्र',
        'en': 'MANTRA TEXT',
      },
      'show_sanskrit': {
        'te': 'సంస్కృతంలో చూడండి',
        'hi': 'संस्कृत में देखें',
        'en': 'Show Sanskrit Script',
      },
      'show_transliteration': {
        'te': 'లిప్యంతరీకరణ చూడండి',
        'hi': 'लिप्यंतरण देखें',
        'en': 'Show Transliteration',
      },
      'japa_counter': {
        'te': 'జప కౌంటర్',
        'hi': 'जप काउंटर',
        'en': 'CHANT COUNTER',
      },
      'chants': {
        'te': 'జపాలు',
        'hi': 'जप',
        'en': 'CHANTS',
      },
      'tap_to_chant': {
        'te': 'జపించడానికి చక్రాన్ని తాకండి',
        'hi': 'जप करने के लिए चक्र को छुएं',
        'en': 'Tap the circle to chant',
      },
      'related_chants': {
        'te': 'సంబంధిత శ్లోకాలు & మంత్రాలు',
        'hi': 'संबंधित मंत्र और श्लोक',
        'en': 'Related Chants',
      },
      'added_to_sadhana': {
        'te': 'దైనందిన సాధనలో జోడించబడింది',
        'hi': 'दैनिक साधना में जोड़ा गया',
        'en': 'ADDED TO DAILY SADHANA',
      },
      'add_to_sadhana': {
        'te': 'దైనందిన సాధనకు జోడించు',
        'hi': 'दैनिक साधना में जोड़ें',
        'en': 'ADD TO DAILY SADHANA',
      },
      'sadhana_snackbar': {
        'te': 'దైనందిన సాధన కొరకు జప మంత్రంగా సెట్ చేయబడింది!',
        'hi': 'दैनिक साधना के लिए सक्रिय जप मंत्र के रूप में सेट किया गया!',
        'en': 'Set as active Japa mantra for Daily Sadhana!',
      },
      'meaning_breakdown': {
        'te': 'భావము & ప్రతిపదార్థం',
        'hi': 'भावार्थ और अनुवाद',
        'en': 'Meaning & Breakdown',
      },
      'complete_translation': {
        'te': 'తాత్పర్యం:',
        'hi': 'पूर्ण अनुवाद:',
        'en': 'Complete Translation:',
      },
      'word_meaning': {
        'te': 'ప్రతిపదార్థం (పదాల అర్థాలు):',
        'hi': 'शब्द-दर-शब्द अर्थ:',
        'en': 'Word-by-Word Meaning:',
      },
      'guide_benefits': {
        'te': 'సాధన సూచనలు & ప్రయోజనాలు',
        'hi': 'साधना मार्गदर्शिका और लाभ',
        'en': 'Sadhana Guide & Benefits',
      },
      'how_to_recite': {
        'te': 'పఠన విధానం / క్రమం',
        'hi': 'कैसे पाठ करें',
        'en': 'How to Recite',
      },
      'best_time': {
        'te': 'ఉత్తమ సమయం',
        'hi': 'जप करने का सबसे अच्छा समय',
        'en': 'Best Time to Chant',
      },
      'spiritual_benefits': {
        'te': 'ఆధ్యాత్మిక ప్రయోజనాలు',
        'hi': 'आध्यात्मिक लाभ',
        'en': 'Spiritual Benefits',
      },
      'origin_context': {
        'te': 'మూలం & ప్రాశస్త్యం',
        'hi': 'उत्पत्ति और संदर्भ',
        'en': 'Origin & Context',
      },
      'source': {
        'te': 'మూలం: ',
        'hi': 'स्रोत: ',
        'en': 'Source: ',
      },
    };
    return labels[key]?[_selectedLang] ?? labels[key]?['en'] ?? '';
  }

  Widget _buildLanguageBar() {
    final langCodes = ['te', 'en'];
    final langLabels = ['తెలుగు', 'English'];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: List.generate(langCodes.length, (index) {
          final code = langCodes[index];
          final label = langLabels[index];
          final isSelected = _selectedLang == code;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedLang = code;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.gold.withOpacity(0.15)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.gold.withOpacity(0.5)
                        : Colors.transparent,
                  ),
                ),
                child: Center(
                  child: Text(
                    label,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color:
                          isSelected ? AppColors.goldLight : AppColors.warmGray,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMantraTextCard() {
    final englishText = widget.sloka.transliteration;
    // We store the story in 'explanation' map
    final teluguStory = widget.sloka.explanation['te'] ?? 'కథ అందుబాటులో లేదు.';

    return GestureDetector(
      onTap: () {
        setState(() {
          _isCardFlipped = !_isCardFlipped;
        });
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 600),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return AnimatedBuilder(
            animation: animation,
            child: child,
            builder: (context, child) {
              final isFront = child!.key == const ValueKey('front');
              final rotation = isFront
                  ? (1 - animation.value) * math.pi
                  : (1 - animation.value) * -math.pi;

              final isVisible = rotation.abs() < (math.pi / 2);

              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateY(rotation),
                alignment: Alignment.center,
                child: isVisible ? child : const SizedBox.shrink(),
              );
            },
          );
        },
        child: _isCardFlipped
            ? _buildCardBack(
                key: const ValueKey('back'), teluguStory: teluguStory)
            : _buildCardFront(
                key: const ValueKey('front'), englishText: englishText),
      ),
    );
  }

  Widget _buildCardFront({required Key key, required String englishText}) {
    return Container(
      key: key,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.35), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.flip_camera_android,
                  color: AppColors.gold, size: 14),
              const SizedBox(width: 6),
              Text(
                'TAP TO FLIP FOR TELUGU MEANING',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            englishText.isNotEmpty
                ? englishText
                : 'English transliteration not available.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: AppColors.textOnDark,
              fontSize: 15,
              height: 1.8,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildCardBack({required Key key, required String teluguStory}) {
    return Container(
      key: key,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: AppColors.primary.withOpacity(0.5), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.flip_camera_android,
                  color: AppColors.primary, size: 14),
              const SizedBox(width: 6),
              Text(
                'TAP TO FLIP TO ENGLISH',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'స్తోత్రం అర్థం & నేపథ్యం:',
            style: GoogleFonts.philosopher(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            teluguStory,
            textAlign: TextAlign.justify,
            style: GoogleFonts.poppins(
              color: Colors.white70,
              fontSize: 14,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccordion(
      int index, String title, IconData icon, Widget content) {
    final isOpen = _expandedAccordions[index] ?? false;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:
              isOpen ? AppColors.gold.withOpacity(0.35) : AppColors.cardBorder,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: () {
              setState(() {
                _expandedAccordions[index] = !isOpen;
              });
            },
            leading: Icon(icon,
                color: isOpen ? AppColors.gold : AppColors.warmGray, size: 20),
            title: Text(
              title,
              style: GoogleFonts.philosopher(
                color: isOpen ? AppColors.goldLight : Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Icon(
              isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: AppColors.gold,
            ),
          ),
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: content,
            ),
            crossFadeState:
                isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  Widget _buildGuideSubSection(String title, String desc) {
    if (desc.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.philosopher(
              color: AppColors.gold,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            desc,
            style: GoogleFonts.poppins(
              color: AppColors.textOnDark.withOpacity(0.95),
              fontSize: 12.5,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChantCounter(WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Text(
            _label('japa_counter'),
            style: GoogleFonts.philosopher(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.gold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              setState(() {
                _sessionChants++;
              });
              final japaState = ref.read(japaProvider);
              final isMatch = japaState.mantraName.toLowerCase() ==
                  widget.sloka.localizedTitle('en').toLowerCase();
              if (isMatch) {
                ref.read(japaProvider.notifier).incrementChant(1);
              }
            },
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black,
                border: Border.all(
                    color: AppColors.gold.withOpacity(0.5), width: 3),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withOpacity(0.15),
                    blurRadius: 16,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$_sessionChants',
                      style: GoogleFonts.cinzel(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _label('chants'),
                      style: GoogleFonts.poppins(
                        fontSize: 9,
                        color: AppColors.gold,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline,
                    color: AppColors.warmGray),
                onPressed: _sessionChants > 0
                    ? () {
                        setState(() {
                          _sessionChants--;
                        });
                        final japaState = ref.read(japaProvider);
                        final isMatch = japaState.mantraName.toLowerCase() ==
                            widget.sloka.localizedTitle('en').toLowerCase();
                        if (isMatch && japaState.completedChants > 0) {
                          ref.read(japaProvider.notifier).incrementChant(-1);
                        }
                      }
                    : null,
              ),
              const SizedBox(width: 20),
              ...[11, 21, 54, 108].map((preset) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _sessionChants += preset;
                        });
                        final japaState = ref.read(japaProvider);
                        final isMatch = japaState.mantraName.toLowerCase() ==
                            widget.sloka.localizedTitle('en').toLowerCase();
                        if (isMatch) {
                          ref
                              .read(japaProvider.notifier)
                              .incrementChant(preset);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.cardBorder),
                        ),
                        child: Text(
                          '+$preset',
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ),
                    ),
                  )),
              const SizedBox(width: 20),
              IconButton(
                icon:
                    const Icon(Icons.add_circle_outline, color: AppColors.gold),
                onPressed: () {
                  setState(() {
                    _sessionChants++;
                  });
                  final japaState = ref.read(japaProvider);
                  final isMatch = japaState.mantraName.toLowerCase() ==
                      widget.sloka.localizedTitle('en').toLowerCase();
                  if (isMatch) {
                    ref.read(japaProvider.notifier).incrementChant(1);
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _label('tap_to_chant'),
            style: GoogleFonts.inter(
                fontSize: 10,
                color: AppColors.warmGray,
                fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedSection(WidgetRef ref) {
    if (widget.sloka.relatedSlokas.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _label('related_chants'),
            style: GoogleFonts.cinzel(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.gold,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.sloka.relatedSlokas.map((id) {
              final cleanTitle = id
                  .replaceAll('stotram_', '')
                  .replaceAll('mantra_', '')
                  .replaceAll('sahasranama_', '')
                  .replaceAll('_', ' ')
                  .toUpperCase();
              return GestureDetector(
                onTap: () => context.push('/slokas/detail/$id'),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.darkCard,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.self_improvement,
                          color: AppColors.gold, size: 14),
                      const SizedBox(width: 6),
                      Text(
                        cleanTitle,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textOnDark,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSadhanaButton(WidgetRef ref) {
    final japaState = ref.watch(japaProvider);
    final isAdded = japaState.mantraName.toLowerCase() ==
        widget.sloka.localizedTitle('en').toLowerCase();
    return Container(
      margin: const EdgeInsets.all(16),
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isAdded ? Colors.black : AppColors.gold,
          foregroundColor: isAdded ? AppColors.gold : Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.gold, width: 1.5),
          ),
          elevation: isAdded ? 0 : 4,
          shadowColor: AppColors.gold.withOpacity(0.3),
        ),
        onPressed: () {
          if (!isAdded) {
            ref.read(japaProvider.notifier).changeMantra(
                  widget.sloka.localizedTitle('en'),
                  108,
                );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: AppColors.darkSurface,
                content: Text(
                  _label('sadhana_snackbar'),
                  style: GoogleFonts.poppins(color: AppColors.goldLight),
                ),
              ),
            );
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(isAdded ? Icons.check_circle : Icons.add_circle, size: 20),
            const SizedBox(width: 8),
            Text(
              isAdded ? _label('added_to_sadhana') : _label('add_to_sadhana'),
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(
    BuildContext context,
    String image,
    bool isFavorited,
    WidgetRef ref,
  ) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      margin: EdgeInsets.only(
        top: topPadding + 8,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      height: isMobile ? 200 : 380,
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
              image,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.darkSurface,
                child: const Center(
                  child: Icon(Icons.self_improvement,
                      color: AppColors.gold, size: 64),
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.85),
                    ],
                    stops: const [0.3, 1.0],
                  ),
                ),
              ),
            ),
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
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/slokas');
                    }
                  },
                ),
              ),
            ),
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
                        .read(favouriteSlokasProvider.notifier)
                        .toggle(widget.sloka.id);
                  },
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.gold.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          widget.sloka.type.toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      DeityChip(category: widget.sloka.deityCategory),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.sloka.localizedTitle(_selectedLang),
                    style: GoogleFonts.cinzel(
                      color: const Color(0xFFD4AF37),
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      shadows: const [
                        Shadow(color: Colors.black, blurRadius: 8)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageAsset = SlokaImageHelper.resolve(widget.sloka.deityCategory);
    final favSlokas = ref.watch(favouriteSlokasProvider);
    final isFavorited = favSlokas.contains(widget.sloka.id);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          const AmbientParticlesBackground(),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: _buildHero(context, imageAsset, isFavorited, ref),
                  ),
                  SliverList(
                    delegate: SliverChildListDelegate([
                      _buildMantraTextCard(),

                      // 1. Meaning & Breakdown Accordion
                      _buildAccordion(
                        0,
                        _label('meaning_breakdown'),
                        Icons.translate,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.sloka
                                .translation(_selectedLang)
                                .isNotEmpty) ...[
                              Text(
                                _label('complete_translation'),
                                style: GoogleFonts.philosopher(
                                  color: AppColors.gold,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                widget.sloka.translation(_selectedLang),
                                style: GoogleFonts.poppins(
                                  color: AppColors.textOnDark.withOpacity(0.95),
                                  fontSize: 12.5,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                            if (widget.sloka.wordByWord.isNotEmpty) ...[
                              Text(
                                _label('word_meaning'),
                                style: GoogleFonts.philosopher(
                                  color: AppColors.gold,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ...widget.sloka.wordByWord.map((wm) => Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${wm.word}  →  ',
                                          style: GoogleFonts.poppins(
                                            color: AppColors.goldLight,
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            wm.meaning,
                                            style: GoogleFonts.poppins(
                                              color: AppColors.textOnDark,
                                              fontSize: 12.5,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )),
                            ],
                          ],
                        ),
                      ),

                      // 2. Sadhana Guide & Benefits Accordion
                      _buildAccordion(
                        1,
                        _label('guide_benefits'),
                        Icons.insights,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildGuideSubSection(
                              _label('how_to_recite'),
                              widget.sloka.recitationMethod?[_selectedLang] ??
                                  widget.sloka.recitationMethod?['en'] ??
                                  '',
                            ),
                            _buildGuideSubSection(
                              _label('best_time'),
                              widget.sloka.bestTimeToChant?[_selectedLang] ??
                                  widget.sloka.bestTimeToChant?['en'] ??
                                  '',
                            ),
                            _buildGuideSubSection(
                              _label('spiritual_benefits'),
                              widget.sloka.spiritualBenefits?[_selectedLang] ??
                                  widget.sloka.spiritualBenefits?['en'] ??
                                  '',
                            ),
                          ],
                        ),
                      ),

                      // 3. Origin & Context Accordion
                      _buildAccordion(
                        2,
                        _label('origin_context'),
                        Icons.history_edu,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (widget.sloka.explanation[_selectedLang]
                                        ?.isNotEmpty ==
                                    true ||
                                widget.sloka.explanation['en']?.isNotEmpty ==
                                    true) ...[
                              Text(
                                widget.sloka.explanation[_selectedLang] ??
                                    widget.sloka.explanation['en'] ??
                                    '',
                                style: GoogleFonts.poppins(
                                  color: AppColors.textOnDark.withOpacity(0.95),
                                  fontSize: 12.5,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            if (widget.sloka.source.isNotEmpty) ...[
                              Row(
                                children: [
                                  Text(
                                    _label('source'),
                                    style: GoogleFonts.philosopher(
                                      color: AppColors.gold,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    widget.sloka.source,
                                    style: GoogleFonts.poppins(
                                      color: AppColors.warmGray,
                                      fontSize: 12,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),

                      _buildChantCounter(ref),
                      _buildRelatedSection(ref),
                      _buildSadhanaButton(ref),
                      const SizedBox(height: 80),
                    ]),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
