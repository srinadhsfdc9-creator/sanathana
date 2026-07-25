import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../../data/models/sloka_model.dart';
import '../../../data/repositories/local_devotional_data.dart';

class MantraDetailScreen extends ConsumerStatefulWidget {
  final String mantraId;

  const MantraDetailScreen({
    Key? key,
    required this.mantraId,
  }) : super(key: key);

  @override
  ConsumerState<MantraDetailScreen> createState() => _MantraDetailScreenState();
}

class _MantraDetailScreenState extends ConsumerState<MantraDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _haloController;
  late Animation<double> _haloAnimation;
  late SlokaModel _mantra;

  int _count = 0;

  @override
  void initState() {
    super.initState();
    _mantra = LocalDevotionalData.slokas[widget.mantraId]!;

    // Breathing Halo Animation (approx 4 seconds in, 4 seconds out)
    _haloController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _haloAnimation = Tween<double>(begin: 0.8, end: 1.2).animate(
      CurvedAnimation(parent: _haloController, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _haloController.dispose();
    super.dispose();
  }

  void _incrementCount() {
    setState(() {
      _count++;
      if (_count >= 108) {
        HapticFeedback.heavyImpact();
      } else {
        HapticFeedback.lightImpact();
      }
    });
  }

  void _resetCount() {
    setState(() {
      _count = 0;
    });
    HapticFeedback.mediumImpact();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = ref.watch(themeModeProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.creamWhite,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? AppColors.textOnDark : AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          _mantra.title['en'] ?? 'Mantra',
          style: GoogleFonts.philosopher(
            color: AppColors.gold,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildTextCard(isDark),
                    const SizedBox(height: 30),
                    _buildPurposeSection(isDark),
                  ],
                ),
              ),
            ),
            _buildInteractiveJapaMala(isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildTextCard(bool isDark) {
    final textColor = isDark ? AppColors.textOnDark : AppColors.textPrimary;
    final String text = _mantra.translations['en'] ?? _mantra.sanskrit;

    // Dynamic font sizing
    double fontSize = text.length > 100 ? 18 : 22;

    return Stack(
      alignment: Alignment.center,
      children: [
        // Breathing Halo Behind Card
        AnimatedBuilder(
          animation: _haloAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _haloAnimation.value,
              child: Container(
                width: double.infinity,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withValues(alpha: isDark ? 0.05 : 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withValues(alpha: 0.1),
                      blurRadius: 40,
                      spreadRadius: 10,
                    )
                  ],
                ),
              ),
            );
          },
        ),

        // Actual Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.creamWhite,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
                color: AppColors.gold.withValues(alpha: 0.3), width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.language,
                color: AppColors.gold.withValues(alpha: 0.5),
                size: 28,
              ),
              const SizedBox(height: 24),
              Text(text,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: fontSize,
                    color: textColor,
                    fontWeight: FontWeight.w500,
                    height: 1.6,
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPurposeSection(bool isDark) {
    final purpose = _mantra.explanation['en'] ?? '';
    if (purpose.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkSurface.withValues(alpha: 0.5)
            : AppColors.creamWhite.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, color: AppColors.gold, size: 18),
              const SizedBox(width: 8),
              Text(
                "Purpose & Benefits",
                style: GoogleFonts.philosopher(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            purpose,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.5,
              color: isDark ? AppColors.textOnDark : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractiveJapaMala(bool isDark) {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 40),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.creamWhite,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Japa Counter",
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.textOnDark.withValues(alpha: 0.6)
                  : AppColors.textPrimary.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: _incrementCount,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CircularProgressIndicator(
                    value: _count / 108,
                    strokeWidth: 4,
                    backgroundColor: AppColors.gold.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold),
                  ),
                ),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.gold,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.gold.withValues(alpha: 0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Center(
                    child: Text(
                      "\$_count",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Target: 108",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: isDark
                      ? AppColors.textOnDark.withValues(alpha: 0.5)
                      : AppColors.textPrimary.withValues(alpha: 0.5),
                ),
              ),
              if (_count > 0) ...[
                const SizedBox(width: 20),
                GestureDetector(
                  onTap: _resetCount,
                  child: Text(
                    "Reset",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ]
            ],
          ),
        ],
      ),
    );
  }
}
