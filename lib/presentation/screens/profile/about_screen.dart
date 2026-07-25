import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/om_divider.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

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
    final isTe = lang == 'te';

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => context.go('/profile'),
        ),
        title: Text(
          isTe ? 'యాప్ గురించి' : 'ABOUT',
          style: GoogleFonts.cinzel(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              // Spiritual symbol header
              _constrained(
                Center(
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [AppColors.goldLight, AppColors.gold],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.gold.withOpacity(0.3),
                          blurRadius: 16,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'ॐ',
                        style: TextStyle(
                          fontFamily: 'NotoSerifDevanagari',
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _constrained(
                Text(
                  isTe ? 'సనాతన ధర్మ దర్శనం' : 'Sanatana Darshan',
                  style: GoogleFonts.cinzel(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldLight,
                    letterSpacing: 1,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 6),
              _constrained(
                Text(
                  isTe ? 'శాశ్వత జ్ఞాన మార్గం' : 'The Path of Eternal Wisdom',
                  style: GoogleFonts.philosopher(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: AppColors.warmGray,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 16),
              _constrained(const OmDivider()),
              const SizedBox(height: 20),

              // ── MISSION SECTION ─────────────────────────────────────
              _constrained(
                _buildCard(
                  title: isTe ? 'మా లక్ష్యం (Our Mission)' : 'Our Mission',
                  content: isTe
                      ? 'సనాతన ధర్మంలోని అమూల్యమైన గ్రంథాలు, పవిత్ర క్షేత్రాల జ్ఞానాన్ని మరియు భక్తి సంపదను ఆధునిక సాంకేతికత ద్వారా అందరికీ సులభంగా అందుబాటులోకి తీసుకురావడమే మా ముఖ్య సంకల్పం. ఈ యాప్ ద్వారా ప్రతి ఒక్కరూ తమ దైనందిన జీవితంలో ఆధ్యాత్మిక శాంతిని మరియు జ్ఞానాన్ని పొందవచ్చు.'
                      : 'Our mission is to preserve, digitalize, and share the eternal heritage of Sanatana Dharma. We strive to bring the wisdom of sacred scriptures, the histories of ancient temples, and daily devotional practices to seekers worldwide in a premium, immersive digital experience.',
                ),
              ),
              const SizedBox(height: 16),

              // ── FEATURES SECTION ────────────────────────────────────
              _constrained(
                _buildFeaturesCard(isTe),
              ),
              const SizedBox(height: 16),

              // ── CONTACT & VERSION SECTION ───────────────────────────
              _constrained(
                _buildCard(
                  title: isTe
                      ? 'సంప్రదించండి (Contact)'
                      : 'Spiritual Inquiry & Feedback',
                  content: isTe
                      ? 'మీకు ఏవైనా ప్రశ్నలు, సూచనలు లేదా అభిప్రాయాలు ఉంటే, దయచేసి మమ్మల్ని సంప్రదించండి:\n\n📧 contact@sanatanadarshan.org\n🌐 www.sanatanadarshan.org\n\nధర్మ రక్షతి రక్షితః 🙏'
                      : 'For inquiries, suggestions, or contributing sacred content, please reach out to us:\n\n📧 contact@sanatanadarshan.org\n🌐 www.sanatanadarshan.org\n\nHari Om Tatsat 🙏',
                ),
              ),
              const SizedBox(height: 24),

              // Footer
              _constrained(
                Text(
                  isTe
                      ? 'వెర్షన్ 1.0.0 • మేడ్ ఇన్ భారత్ 🇮🇳'
                      : 'Version 1.0.0 • Made in Bharat 🇮🇳',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppColors.warmGray.withOpacity(0.6),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.philosopher(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: Colors.white.withOpacity(0.9),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesCard(bool isTe) {
    final features = [
      (
        isTe ? 'పవిత్ర ప్రయాణాలు (Sacred Journeys)' : 'Sacred Journeys',
        isTe
            ? '12 జ్యోతిర్లింగాలు, 51 శక్తి పీఠాలు, చార్ ధామ్ మరియు పంచారామ క్షేత్రాల గురించి సమగ్ర సమాచారం.'
            : 'Detailed guide to 12 Jyotirlingas, 51 Shakti Peethas, Char Dham, and Pancharama Kshetras with offline maps.'
      ),
      (
        isTe ? 'దివ్య గ్రంథాలు (Sacred Scriptures)' : 'Sacred Scriptures',
        isTe
            ? 'భగవద్గీత, రామాయణం, మహాభారతం మరియు శివ పురాణాల తెలుగు/ఇంగ్లీష్ అనువాదాలు, వివరణలు.'
            : 'Explore Bhagavad Gita, Ramayana, Mahabharata, and Shiva Purana with word-by-word translations.'
      ),
      (
        isTe ? 'భక్తి సాధన (Devotional Sadhana)' : 'Devotional Sadhana',
        isTe
            ? 'మంత్రాలు, స్తోత్రాలు, సహస్రనామాలు మరియు పురాణాలు జప కౌంటర్ సహాయంతో.'
            : 'Chant mantras, stotrams, and sahasranamams with interactive Japa counter.'
      ),
      (
        isTe ? 'దైనందిన జ్ఞానం (Daily Wisdom)' : 'Daily Wisdom',
        isTe
            ? 'రోజువారీ పంచాంగం, శుభ సమయాలు మరియు గీతా జ్ఞాన సందేశాలు.'
            : 'Stay updated with daily Panchang details and inspirational Gita wisdom quote banners.'
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isTe ? 'యాప్ ముఖ్య విభాగాలు' : 'Core Features',
            style: GoogleFonts.philosopher(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.goldLight,
            ),
          ),
          const SizedBox(height: 12),
          Column(
            children: features.map((f) {
              final (fTitle, fDesc) = f;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 3),
                      child: Icon(Icons.brightness_7,
                          color: AppColors.gold, size: 14),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            fTitle,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            fDesc,
                            style: GoogleFonts.inter(
                              fontSize: 11.5,
                              color: AppColors.warmGray,
                              height: 1.4,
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
        ],
      ),
    );
  }
}
