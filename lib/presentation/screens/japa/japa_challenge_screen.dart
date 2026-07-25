import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/om_divider.dart';

class JapaChallengeScreen extends ConsumerWidget {
  const JapaChallengeScreen({super.key});

  // Dynamic Deity image based on selected mantra
  String _getDeityImage(String mantra) {
    final lower = mantra.toLowerCase();
    if (lower.contains('shiva') || lower.contains('mrityunjaya')) {
      return 'assets/images/hero_kailash_shiva.png';
    } else if (lower.contains('narayanaya') || lower.contains('vishnu')) {
      return 'assets/images/sahasranamas_new.png';
    } else if (lower.contains('krishna')) {
      return 'assets/images/hero_krishna_new.jpg';
    } else if (lower.contains('rama')) {
      return 'assets/images/hero_ram_ayodhya_new.jpg';
    } else if (lower.contains('hanuman')) {
      return 'assets/images/track_hanuman.png';
    } else if (lower.contains('gayatri')) {
      return 'assets/images/track_gayatri.png';
    } else {
      return 'assets/images/japa_mala.png';
    }
  }

  // Localized benefits
  String _getMantraBenefits(String mantra, bool isTe) {
    final lower = mantra.toLowerCase();
    if (lower.contains('shiva')) {
      return isTe
          ? '• ప్రశాంతతను ఇస్తుంది మరియు మనస్సులోని ప్రతికూలతలను తొలగిస్తుంది.\n• నిగ్రహ శక్తిని మరియు అంతర్గత క్రమశిక్షణను పెంపొందిస్తుంది.\n• శివుని అనుగ్రహాన్ని చేకూర్చి ఆత్మవిశ్వాసాన్ని ఇస్తుంది.'
          : '• Brings deep peace of mind and dissolves negative thought patterns.\n• Cultivates self-control, mental clarity, and internal discipline.\n• Invokes Lord Shiva\'s blessing of absolute calmness and protection.';
    } else if (lower.contains('narayanaya')) {
      return isTe
          ? '• శ్రీమన్నారాయణుడి రక్షణను మరియు సకల శుభాలను చేకూరుస్తుంది.\n• పాప విముక్తి కలిగించి మోక్ష మార్గాన్ని సుగమం చేస్తుంది.\n• జీవితంలోని ఆటంకాలను మరియు చింతలను హరిస్తుంది.'
          : '• Invokes Lord Vishnu\'s infinite protection, bringing peace and prosperity.\n• Dissolves past karma and facilitates the path to spiritual liberation (Moksha).\n• Removes deep-seated anxiety and wordly obstacles.';
    } else if (lower.contains('krishna')) {
      return isTe
          ? '• హృదయాన్ని పవిత్రం చేసి పరమ శాంతిని ప్రసాదిస్తుంది.\n• కృష్ణ భక్తిని మరియు అంతర్గత ఆనందాన్ని కలిగిస్తుంది.\n• మానసిక ఒత్తిడి మరియు అలసటను దూరం చేస్తుంది.'
          : '• Purifies the mirror of the heart and awakens love of God.\n• Floods the consciousness with transcendental joy and devotion.\n• Counters the stress and anxieties of the modern age.';
    } else if (lower.contains('rama')) {
      return isTe
          ? '• సత్యం, ధర్మం మరియు సదాచార మార్గాలను అలవరుస్తుంది.\n• భయాలు మరియు మానసిక ఆందోళనలను నివారిస్తుంది.\n• హృదయానికి అమితమైన ఆనందాన్ని మరియు శాంతిని ఇస్తుంది.'
          : '• Connects the mind with truth, righteousness (Dharma), and moral strength.\n• Dissolves inner fear and instills supreme peace.\n• Invokes the noble attributes and protective presence of Lord Rama.';
    } else if (lower.contains('hanuman')) {
      return isTe
          ? '• సమస్త భయాలను పోగొట్టి అద్భుతమైన ధైర్యాన్ని ఇస్తుంది.\n• శారీరక బలాన్ని, మానసిక దృఢత్వాన్ని మరియు ఉత్సాహాన్ని ఇస్తుంది.\n• కార్య సాధనలో వచ్చే విఘ్నాలను తొలగిస్తుంది.'
          : '• Dispels all fears, doubts, and negative energy.\n• Bestows physical strength, mental resolve, and vital energy (Prana).\n• Removes planetary afflictions and grants protective grace.';
    } else if (lower.contains('gayatri')) {
      return isTe
          ? '• బుద్ధిని తీక్షణము చేసి విద్యా మేధస్సును పెంచుతుంది.\n• మనస్సును తేజోవంతం చేసి ప్రకాశవంతమైన కాంతిని ఇస్తుంది.\n• సకల గాయత్రీ మాత అనుగ్రహాన్ని ప్రసాదిస్తుంది.'
          : '• Stimulates spiritual intellect (Dhi) and sharpens memory.\n• Dispels spiritual darkness, illuminating the inner consciousness.\n• Harmonizes the vital energy fields and purifies the throat chakra.';
    } else if (lower.contains('mrityunjaya')) {
      return isTe
          ? '• అకాల మృత్యు భయాలను పోగొట్టి దీర్ఘాయుష్షును ఇస్తుంది.\n• దీర్ఘకాలిక అనారోగ్యాలను నయం చేసే స్వస్థతని ఇస్తుంది.\n• శారీరక-ఆధ్యాత్మిక రక్షణను సమకూరుస్తుంది.'
          : '• Overcomes the fear of death, disease, and accidental harm.\n• Bestows rejuvenation, longevity, and deep cell healing.\n• Acts as a powerful shield against emotional and psychic attacks.';
    } else {
      return isTe
          ? '• మనస్సును ఏకాగ్రం చేస్తుంది మరియు నిత్య సాధనా నియమాన్ని పెంపొందిస్తుంది.\n• సంకల్ప శక్తిని మరియు ఆత్మవిశ్వాసాన్ని బలపరుస్తుంది.\n• చంచలమైన మనస్సును ప్రశాంతత వైపు నడిపిస్తుంది.'
          : '• Enhances concentration and establishes routine spiritual discipline.\n• Calms the nervous system and builds inner focus.\n• Cultivates alignment with your personal daily spiritual resolution.';
    }
  }

  // Localized Quotes
  String _getMantraQuote(String mantra, bool isTe) {
    final lower = mantra.toLowerCase();
    if (lower.contains('shiva')) {
      return isTe
          ? '"నిశ్శబ్దం యొక్క లోతులలో, ఓం నమః శివాయ అనే ప్రణవ నాదం ప్రతిధ్వనిస్తుంది."'
          : '"In the depth of silence, the sound of Om Namah Shivaya resonates."';
    } else if (lower.contains('narayanaya')) {
      return isTe
          ? '"నారాయణునికి శరణుజొచ్చినవాడు సమస్త లౌకిక దుఃఖాల నుండి విముక్తి పొందుతాడు."'
          : '"He who surrenders to Lord Narayana finds refuge from all worldly sorrows."';
    } else if (lower.contains('krishna')) {
      return isTe
          ? '"భగవన్నామ స్మరణతో హృదయమునందలి మాలిన్యమంతా కొట్టుకుపోయి ఆత్మశుద్ధి కలుగుతుంది."'
          : '"Chant the holy names and your heart will be cleansed of all dust accumulated for years."';
    } else if (lower.contains('rama')) {
      return isTe
          ? '"రామనామం సంసార సాగరాన్ని దాటించే దివ్యమైన వారధి."'
          : '"Rama\'s name is the bridge across the ocean of worldly existence."';
    } else if (lower.contains('hanuman')) {
      return isTe
          ? '"హనుమంతుని స్మరించిన చోట బలము, బుద్ధి, యశస్సు మరియు ధైర్యము ఎల్లప్పుడూ వెల్లివిరుస్తాయి."'
          : '"Where Hanuman is remembered, strength, wisdom, and courage always reside."';
    } else if (lower.contains('gayatri')) {
      return isTe
          ? '"జగత్కర్తయైన ఆ సవితృదేవుని దివ్య తేజస్సును ధ్యానిస్తున్నాము; అది మన బుద్ధులను సన్మార్గమున ప్రేరేపించుగాక."'
          : '"We meditate on the glory of that Creator who has created this Universe; may He enlighten our minds."';
    } else if (lower.contains('mrityunjaya')) {
      return isTe
          ? '"ముక్కంటి దేవుడైన పరమశివుడిని ఆరాధిస్తున్నాము; ఆయన మనల్ని మృత్యుపాశాల నుండి విముక్తులను చేసి మోక్షమార్గాన నడుపుగాక."'
          : '"Worship the three-eyed Lord Shiva, who nourishes and releases us from death unto immortality."';
    } else {
      return isTe
          ? '"పవిత్ర ధ్వనిని పదేపదే జపించడం వలన చంచలమైన మనస్సు ప్రశాంతమై ఆత్మ వైపు మళ్ళుతుంది."'
          : '"The repetition of a sacred sound brings the wandering mind back to its source."';
    }
  }

  void _showGoalEditDialog(
      BuildContext context, WidgetRef ref, int currentGoal) {
    final controller = TextEditingController(text: currentGoal.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder, width: 1.2),
        ),
        title: Text(
          'Edit Daily Goal',
          style: GoogleFonts.philosopher(
              color: AppColors.goldLight, fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Number of Chants',
            labelStyle: TextStyle(color: AppColors.warmGray),
            enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.gold)),
            focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.goldLight)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL',
                style: TextStyle(color: AppColors.warmGray)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              final newGoal = int.tryParse(controller.text) ?? currentGoal;
              if (newGoal > 0) {
                ref.read(japaProvider.notifier).updateGoal(newGoal);
              }
              Navigator.pop(context);
            },
            child: const Text('SAVE'),
          ),
        ],
      ),
    );
  }

  void _showResetConfirmDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder, width: 1.2),
        ),
        title: Text(
          'Reset Progress',
          style: GoogleFonts.philosopher(
              color: AppColors.error, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to reset today\'s Japa chant progress to 0?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCEL',
                style: TextStyle(color: AppColors.warmGray)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              ref.read(japaProvider.notifier).resetProgress();
              Navigator.pop(context);
            },
            child: const Text('RESET'),
          ),
        ],
      ),
    );
  }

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
    const isTe = false;
    final japaState = ref.watch(japaProvider);
    final japaNotifier = ref.read(japaProvider.notifier);

    final heroImage = _getDeityImage(japaState.mantraName);
    final benefits = _getMantraBenefits(japaState.mantraName, isTe);
    final quote = _getMantraQuote(japaState.mantraName, isTe);

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: CustomScrollView(
            slivers: [
              // ── 1. Hero Artwork AppBar ─────────────────────────────────────
              SliverToBoxAdapter(
                child: _buildHero(
                  context,
                  heroImage,
                  isTe ? 'దైనందిన జప సాధన' : 'DAILY JAPA CHALLENGE',
                  japaState.mantraName,
                ),
              ),
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 8),

                    // Today's Progress Ring
                    _constrained(
                      Center(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 170,
                              height: 170,
                              child: CircularProgressIndicator(
                                value: japaState.targetChants > 0
                                    ? (japaState.completedChants /
                                            japaState.targetChants)
                                        .clamp(0.0, 1.0)
                                    : 0,
                                strokeWidth: 9,
                                backgroundColor: Colors.white10,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                    AppColors.gold),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${japaState.completedChants}',
                                  style: GoogleFonts.cinzel(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  '/ ${japaState.targetChants}',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: AppColors.warmGray,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  japaState.completedChants >=
                                          japaState.targetChants
                                      ? (isTe ? 'పూర్తయింది' : 'COMPLETED')
                                      : (isTe ? 'జపాలు' : 'CHANTS'),
                                  style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                    color: japaState.completedChants >=
                                            japaState.targetChants
                                        ? AppColors.success
                                        : AppColors.gold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Selected Mantra Section
                    _constrained(
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.darkSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: AppColors.cardBorder, width: 1.2),
                        ),
                        child: Column(
                          children: [
                            Text(
                              isTe ? 'ఎంచుకున్న మంత్రం' : 'Selected Mantra',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: AppColors.warmGray,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              japaState.mantraName,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.philosopher(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 12),
                            InkWell(
                              onTap: () => context.go('/japa/change'),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Text(
                                  isTe
                                      ? '[ మంత్రం మార్చండి ]'
                                      : '[ Change Mantra ]',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppColors.gold,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Daily Goal Settings
                    _constrained(
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isTe ? 'దైనందిన లక్ష్యం:  ' : 'Daily Goal:  ',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: AppColors.warmGray,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _showGoalEditDialog(
                                context, ref, japaState.targetChants),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.darkSurface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: AppColors.cardBorder, width: 1.0),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.edit,
                                      color: AppColors.gold, size: 12),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${japaState.targetChants} ${isTe ? 'జపాలు' : 'Chants'}',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Quick Add Section
                    _constrained(
                      Column(
                        children: [
                          Text(
                            isTe ? 'జపాలను జోడించండి' : 'Quick Add Chants',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              color: AppColors.warmGray,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildQuickAddButton(ref, '+1', 1),
                              const SizedBox(width: 10),
                              _buildQuickAddButton(ref, '+11', 11),
                              const SizedBox(width: 10),
                              _buildQuickAddButton(ref, '+27', 27),
                              const SizedBox(width: 10),
                              _buildQuickAddButton(ref, '+54', 54),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Reset Today's Progress Button
                    _constrained(
                      Center(
                        child: TextButton.icon(
                          onPressed: () =>
                              _showResetConfirmDialog(context, ref),
                          icon: const Icon(Icons.refresh,
                              color: Colors.redAccent, size: 16),
                          label: Text(
                            isTe
                                ? "ఈ రోజు ప్రగతిని రీసెట్ చేయండి"
                                : "Reset Today's Progress",
                            style: GoogleFonts.poppins(
                              color: Colors.redAccent,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _constrained(const OmDivider()),
                    const SizedBox(height: 16),

                    // Benefits Section
                    _constrained(
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isTe
                                ? 'ఈ మంత్రం యొక్క ప్రయోజనాలు'
                                : 'Benefits of This Mantra',
                            style: GoogleFonts.philosopher(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldLight,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            benefits,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    _constrained(const OmDivider()),
                    const SizedBox(height: 16),

                    // Quote of the Day
                    _constrained(
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.darkSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppColors.cardBorder.withOpacity(0.5),
                              width: 1.0),
                        ),
                        child: Column(
                          children: [
                            Text(
                              isTe
                                  ? 'నేటి ఆధ్యాత్మిక సూక్తి'
                                  : 'Quote of the Day',
                              style: GoogleFonts.philosopher(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.gold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              quote,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: Colors.white,
                                fontStyle: FontStyle.italic,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _constrained(const OmDivider()),
                    const SizedBox(height: 16),

                    // Last 7 Days History
                    _constrained(
                      _buildHistorySection(context, japaState, isTe),
                    ),
                    const SizedBox(height: 100), // Navigation spacing
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAddButton(WidgetRef ref, String label, int value) {
    return SizedBox(
      width: 72,
      child: ElevatedButton(
        onPressed: () {
          ref.read(japaProvider.notifier).incrementChant(value);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: AppColors.gold,
          side: const BorderSide(color: AppColors.gold, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildHistorySection(
      BuildContext context, JapaState state, bool isTe) {
    // Generate dates for the last 7 days going backward up to today
    final today = DateTime.now();
    final last7Days =
        List.generate(7, (i) => today.subtract(Duration(days: 6 - i)));

    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final monthsTe = [
      'జన',
      'ఫిబ్ర',
      'మార్చి',
      'ఏప్రి',
      'మే',
      'జూన్',
      'జూలై',
      'ఆగ',
      'సెప్ట',
      'అక్టో',
      'నవం',
      'డిసెం'
    ];

    // Determine max value in history to scale bars properly
    int maxChants = state.targetChants;
    for (final day in last7Days) {
      final dateStr =
          '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
      final count = state.history[dateStr] ?? 0;
      if (count > maxChants) {
        maxChants = count;
      }
    }
    if (maxChants <= 0) maxChants = 108;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              isTe ? 'సాధన చరిత్ర' : 'Challenge History',
              style: GoogleFonts.philosopher(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.goldLight,
              ),
            ),
            const Spacer(),
            Text(
              isTe ? 'గత 7 రోజులు' : 'Last 7 Days',
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.warmGray,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.darkSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder, width: 1.0),
          ),
          child: Column(
            children: [
              // Horizontal Bars
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: last7Days.map((day) {
                  final dateStr =
                      '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
                  final count = state.history[dateStr] ?? 0;
                  final isToday = day.day == today.day &&
                      day.month == today.month &&
                      day.year == today.year;

                  final double barHeight =
                      (count / maxChants * 80).clamp(2.0, 80.0);
                  final isGoalMet = count >= state.targetChants;

                  final dateLabel = isToday
                      ? (isTe ? 'నేడు' : 'Today')
                      : '${day.day} ${isTe ? monthsTe[day.month - 1] : months[day.month - 1]}';

                  return Column(
                    children: [
                      Text(
                        '$count',
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          color: isToday ? Colors.white : AppColors.warmGray,
                          fontWeight:
                              isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 14,
                        height: barHeight,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(4)),
                          gradient: isGoalMet
                              ? const LinearGradient(
                                  colors: [AppColors.goldLight, AppColors.gold],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                )
                              : LinearGradient(
                                  colors: [
                                    AppColors.warmGray.withOpacity(0.35),
                                    AppColors.warmGray.withOpacity(0.2),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        dateLabel,
                        style: GoogleFonts.poppins(
                          fontSize: 8.5,
                          color: isToday ? AppColors.gold : AppColors.warmGray,
                          fontWeight:
                              isToday ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              // Streak Display
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.local_fire_department,
                      color: AppColors.accent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    isTe
                        ? 'నిరంతర సాధన: ${state.streakDays} రోజులు'
                        : 'Current Streak: ${state.streakDays} Days',
                    style: GoogleFonts.philosopher(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHero(
      BuildContext context, String bannerImage, String title, String subtitle) {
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
              bannerImage,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.darkCard),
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
                  onPressed: () => context.go('/home'),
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
                  Text(
                    title,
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
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: isMobile ? 11 : 13,
                      shadows: const [
                        Shadow(color: Colors.black, blurRadius: 6)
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
}
