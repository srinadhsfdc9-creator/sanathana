import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _omController;
  late AnimationController _fadeController;
  late Animation<double> _omScale;
  late Animation<double> _omFade;
  late Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _omController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _omScale = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _omController, curve: Curves.elasticOut),
    );
    _omFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
          parent: _omController,
          curve: const Interval(0.0, 0.4, curve: Curves.easeIn)),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    _omController.forward().then((_) {
      _fadeController.forward().then((_) {
        Future.delayed(const Duration(seconds: 1), _navigate);
      });
    });
  }

  Future<void> _navigate() async {
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final seen = prefs.getBool('onboarding_seen') ?? false;
    if (mounted) {
      context.go(seen ? '/home' : '/onboarding');
    }
  }

  @override
  void dispose() {
    _omController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF6B00),
              Color(0xFFCC5500),
              Color(0xFF8B1A00),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Om symbol
                AnimatedBuilder(
                  animation: _omController,
                  builder: (_, __) => Transform.scale(
                    scale: _omScale.value,
                    child: Opacity(
                      opacity: _omFade.value,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withAlpha(26),
                          border:
                              Border.all(color: AppColors.goldLight, width: 2),
                        ),
                        child: const Center(
                          child: Text(
                            'ॐ',
                            style: TextStyle(
                              fontFamily: 'NotoSerifDevanagari',
                              fontSize: 64,
                              color: AppColors.goldLight,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // App name
                FadeTransition(
                  opacity: _textFade,
                  child: Column(
                    children: [
                      const Text(
                        AppStrings.appNameSanskrit,
                        style: TextStyle(
                          fontFamily: 'NotoSerifDevanagari',
                          fontSize: 28,
                          color: AppColors.goldLight,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppStrings.appName.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Decorative divider
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                              width: 60,
                              height: 1,
                              color: AppColors.goldLight.withAlpha(128)),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'ॐ',
                              style: TextStyle(
                                  color: AppColors.goldLight, fontSize: 16),
                            ),
                          ),
                          Container(
                              width: 60,
                              height: 1,
                              color: AppColors.goldLight.withAlpha(128)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        AppStrings.tagline,
                        style: TextStyle(
                          fontFamily: 'NotoSerifDevanagari',
                          fontSize: 16,
                          color: AppColors.creamWhite,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        AppStrings.taglineEn,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
