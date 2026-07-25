import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/om_divider.dart';
import '../../../data/services/seed_data.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final isTe = lang == 'te';
    final notificationsEnabled = ref.watch(notificationsEnabledProvider);

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          isTe ? 'ప్రొఫైల్' : 'PROFILE',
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
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Header Icon & Greeting
                  const Icon(
                    Icons.account_circle,
                    size: 80,
                    color: AppColors.gold,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    isTe ? 'హరి ఓం 🙏' : 'Hari Om 🙏',
                    style: GoogleFonts.cinzel(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.goldLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isTe
                        ? 'సనాతన ధర్మ దర్శనానికి స్వాగతం'
                        : 'Welcome to Sanatana Darshan',
                    style: GoogleFonts.philosopher(
                      fontSize: 14,
                      color: AppColors.warmGray,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const OmDivider(),
                  const SizedBox(height: 10),

                  // Favorites Navigation Row
                  _buildNavTile(
                    context: context,
                    icon: Icons.favorite,
                    title: isTe ? 'ఇష్టమైనవి (Favorites)' : 'Favorites',
                    subtitle: isTe
                        ? 'భద్రపరిచిన ఆలయాలు, గ్రంథాలు, మంత్రాలు మరియు స్తోత్రాలు చూడండి.'
                        : 'View saved temples, scriptures, mantras and stotrams.',
                    routePath: '/favourites',
                  ),
                  _buildThinDivider(),

                  // Continue Reading Navigation Row
                  _buildNavTile(
                    context: context,
                    icon: Icons.menu_book,
                    title: isTe ? 'పఠనం కొనసాగించండి' : 'Continue Reading',
                    subtitle: isTe
                        ? 'గతంలో తెరిచిన గ్రంథ అధ్యాయాలు మరియు భక్తి కంటెంట్‌ను పునఃప్రారంభించండి.'
                        : 'Resume previously opened scripture chapters and devotional content.',
                    routePath: '/continue-reading',
                  ),
                  _buildThinDivider(),

                  // Language Preference Row
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.language,
                                color: AppColors.gold, size: 22),
                            const SizedBox(width: 12),
                            Text(
                              isTe ? 'భాష (Language)' : 'Language',
                              style: GoogleFonts.philosopher(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.only(left: 34),
                          child: Row(
                            children: [
                              _buildLanguageChip(
                                label: 'English',
                                isSelected: lang == 'en',
                                onTap: () =>
                                    _updateLanguage(context, ref, 'en'),
                              ),
                              const SizedBox(width: 12),
                              _buildLanguageChip(
                                label: 'తెలుగు (Telugu)',
                                isSelected: lang == 'te',
                                onTap: () =>
                                    _updateLanguage(context, ref, 'te'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildThinDivider(),

                  // Notification Toggle Row
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(Icons.notifications,
                                  color: AppColors.gold, size: 22),
                              const SizedBox(width: 12),
                              Text(
                                isTe ? 'నోటిఫికేషన్లు' : 'Notifications',
                                style: GoogleFonts.philosopher(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: notificationsEnabled,
                          activeColor: AppColors.gold,
                          activeTrackColor: AppColors.gold.withOpacity(0.3),
                          inactiveThumbColor: AppColors.warmGray,
                          inactiveTrackColor: Colors.grey.withOpacity(0.2),
                          onChanged: (val) {
                            ref
                                .read(notificationsEnabledProvider.notifier)
                                .toggle(val);
                          },
                        ),
                      ],
                    ),
                  ),
                  _buildThinDivider(),

                  // Rate App Button
                  _buildActionTile(
                    icon: Icons.star,
                    title: isTe ? 'యాప్‌ను రేట్ చేయండి' : 'Rate App',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isTe
                              ? 'ఆప్ స్టోర్‌కి మళ్ళించబడుతోంది...'
                              : 'Redirecting to App Store rating page...'),
                        ),
                      );
                    },
                  ),
                  _buildThinDivider(),

                  // Share App Button
                  _buildActionTile(
                    icon: Icons.share,
                    title: isTe ? 'యాప్‌ను షేర్ చేయండి' : 'Share App',
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isTe
                              ? 'యాప్ షేరింగ్ లింక్ కాపీ చేయబడింది!'
                              : 'App sharing link copied to clipboard!'),
                        ),
                      );
                    },
                  ),
                  _buildThinDivider(),

                  // About Navigation Row
                  _buildNavTile(
                    context: context,
                    icon: Icons.info,
                    title: isTe
                        ? 'సనాతన ధర్మ దర్శనం గురించి'
                        : 'About Sanatana Darshan',
                    subtitle: isTe
                        ? 'యాప్ వివరణ, మిషన్ మరియు వెర్షన్ సమాచారం.'
                        : 'Show App description, Mission and Version.',
                    routePath: '/about',
                  ),
                  _buildThinDivider(),

                  // Developer Seeding Option
                  _buildActionTile(
                    icon: Icons.settings_suggest,
                    title: isTe
                        ? 'ఫైర్‌స్టోర్ డేటాను సీడ్ చేయండి (Developer)'
                        : 'Seed Firestore Database (Developer)',
                    onTap: () => _seedDatabase(context),
                  ),
                  _buildThinDivider(),

                  // Footer Version info
                  const SizedBox(height: 24),
                  Text(
                    isTe ? 'వెర్షన్ 1.0.0' : 'Version 1.0.0',
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: AppColors.warmGray.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThinDivider() {
    return Divider(
      color: AppColors.gold.withOpacity(0.25),
      thickness: 0.8,
      height: 20,
    );
  }

  Widget _buildNavTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required String routePath,
  }) {
    return InkWell(
      onTap: () => context.go(routePath),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.gold, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.philosopher(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.warmGray,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.gold, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.philosopher(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.gold, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.gold.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.gold : AppColors.cardBorder,
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? AppColors.gold : Colors.white70,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Future<void> _updateLanguage(
      BuildContext context, WidgetRef ref, String newLang) async {
    ref.read(languageProvider.notifier).state = newLang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', newLang);
    if (context.mounted) {
      await context.setLocale(Locale(newLang));
    }
  }

  void _seedDatabase(BuildContext context) async {
    BuildContext? dialogContext;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (innerContext) {
        dialogContext = innerContext;
        return AlertDialog(
          backgroundColor: AppColors.darkSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.cardBorder, width: 1.2),
          ),
          content: Row(
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                    color: AppColors.gold, strokeWidth: 2.0),
              ),
              const SizedBox(width: 20),
              Text(
                'Seeding Firestore...',
                style:
                    GoogleFonts.philosopher(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        );
      },
    );

    try {
      await SeedData.seedAll();
      if (dialogContext != null && dialogContext!.mounted) {
        Navigator.pop(
            dialogContext!); // Dismiss loading dialog using dialog context
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Database seeded successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (dialogContext != null && dialogContext!.mounted) {
        Navigator.pop(
            dialogContext!); // Dismiss loading dialog using dialog context
      }
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Seeding failed: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}
