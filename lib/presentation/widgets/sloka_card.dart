import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/sloka_image_helper.dart';
import '../../data/models/sloka_model.dart';
import '../providers/app_providers.dart';
import 'deity_chip.dart';
import 'animations/premium_animations.dart';

class SlokaCard extends ConsumerWidget {
  final SlokaModel sloka;
  final String lang;

  const SlokaCard({super.key, required this.sloka, required this.lang});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeProvider);
    final heroAsset = SlokaImageHelper.resolve(sloka.deityCategory);

    return TiltCardWrapper(
      child: GestureDetector(
        onTap: () => sloka.type == 'mantra'
            ? context.push('/slokas/mantra/${sloka.id}')
            : context.push('/slokas/detail/${sloka.id}'),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.creamWhite,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.35 : 0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Deity Image Banner ─────────────────────────────────
              SizedBox(
                height: 110,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      heroAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.darkElevated,
                        child: const Center(
                          child: Icon(Icons.self_improvement,
                              color: AppColors.primary, size: 36),
                        ),
                      ),
                    ),
                    // Gradient overlay
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.72),
                            ],
                            stops: const [0.3, 1.0],
                          ),
                        ),
                      ),
                    ),
                    // Type badge top-left
                    Positioned(
                      top: 8,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.88),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          sloka.type.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 9,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                    ),
                    // Deity chip top-right
                    Positioned(
                      top: 6,
                      right: 8,
                      child:
                          DeityChip(category: sloka.deityCategory, small: true),
                    ),
                    // Title on image bottom
                    Positioned(
                      bottom: 8,
                      left: 10,
                      right: 10,
                      child: Text(
                        sloka.localizedTitle(lang),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Philosopher',
                          color: AppColors.textOnDark,
                          letterSpacing: 0.2,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),

              // ── Card Body ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sanskrit preview / Transliteration preview
                    Text(
                      (lang == 'en')
                          ? sloka.transliteration
                          : sloka.localizedSanskrit(lang),
                      style: (lang == 'en')
                          ? const TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: Colors.white70,
                            )
                          : AppTypography.sanskritSmall
                              .copyWith(fontSize: 14)
                              .copyWith(
                                color: isDark
                                    ? AppColors.textOnDark.withOpacity(0.72)
                                    : AppColors.textSecondary,
                              ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),

                    // Action row
                    Row(
                      children: [
                        if (sloka.source.isNotEmpty)
                          Text(
                            sloka.source,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.warmGray,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        const Spacer(),
                        Icon(Icons.bookmark_border,
                            color: AppColors.primary, size: 20),
                        const SizedBox(width: 10),
                        Icon(Icons.share_outlined,
                            color: AppColors.primary, size: 20),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
