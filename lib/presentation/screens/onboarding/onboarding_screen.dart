import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../providers/app_providers.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  String _selectedLang = 'en';

  final _pages = [
    _OnboardingPage(
      title: AppStrings.onboarding1Title,
      subtitle: AppStrings.onboarding1Subtitle,
      emoji: '🛕',
      color: AppColors.primaryDark,
    ),
    _OnboardingPage(
      title: AppStrings.onboarding2Title,
      subtitle: AppStrings.onboarding2Subtitle,
      emoji: '📿',
      color: Color(0xFF880E4F),
    ),
    _OnboardingPage(
      title: AppStrings.onboarding3Title,
      subtitle: AppStrings.onboarding3Subtitle,
      emoji: '🌐',
      color: AppColors.goldDark,
      isLanguage: true,
    ),
  ];

  void _next() {
    if (_page < _pages.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('onboarding_seen', true);
    await prefs.setString('language', _selectedLang);
    ref.read(languageProvider.notifier).state = _selectedLang;
    if (mounted) {
      await context.setLocale(Locale(_selectedLang));
      context.go('/home');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            onPageChanged: (i) => setState(() => _page = i),
            itemCount: _pages.length,
            itemBuilder: (_, i) {
              final pg = _pages[i];
              return _buildPage(pg);
            },
          ),
          // Skip
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 20,
            child: TextButton(
              onPressed: _finish,
              child: Text(AppStrings.skip,
                  style: TextStyle(color: Colors.white.withAlpha(204))),
            ),
          ),
          // Bottom controls
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: _pages.length,
                  effect: WormEffect(
                    dotColor: Colors.white.withAlpha(77),
                    activeDotColor: AppColors.goldLight,
                    dotHeight: 8,
                    dotWidth: 8,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.goldLight,
                    foregroundColor: AppColors.deepBrown,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32)),
                  ),
                  child: Text(
                    _page == _pages.length - 1
                        ? AppStrings.getStarted
                        : AppStrings.next,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(_OnboardingPage pg) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.primary,
            pg.color,
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 80, 24, 140),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(pg.emoji, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 32),
              Text(
                pg.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                pg.subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withAlpha(204),
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              if (pg.isLanguage) ...[
                const SizedBox(height: 32),
                _LanguageGrid(
                  selected: _selectedLang,
                  onSelect: (lang) => setState(() => _selectedLang = lang),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingPage {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final bool isLanguage;

  const _OnboardingPage({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    this.isLanguage = false,
  });
}

class _LanguageGrid extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _LanguageGrid({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      children: AppStrings.languages.entries.map((entry) {
        final isSelected = selected == entry.key;
        return GestureDetector(
          onTap: () => onSelect(entry.key),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color:
                  isSelected ? AppColors.goldLight : Colors.white.withAlpha(26),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.goldLight : Colors.white38,
                width: 1.5,
              ),
            ),
            child: Text(
              entry.value,
              style: TextStyle(
                color: isSelected ? AppColors.deepBrown : Colors.white,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
