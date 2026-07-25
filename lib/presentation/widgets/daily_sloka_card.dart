import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_decorations.dart';
import '../../core/theme/app_typography.dart';
import '../providers/app_providers.dart';
import 'animations/premium_animations.dart';

class DailySlokaCard extends ConsumerWidget {
  const DailySlokaCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final slokaAsync = ref.watch(dailySlokaProvider);
    final lang = ref.watch(languageProvider);

    return slokaAsync.when(
      loading: () => _buildSkeleton(),
      error: (_, __) => const SizedBox.shrink(),
      data: (sloka) {
        if (sloka == null) return const SizedBox.shrink();

        final frontCard = Container(
          padding: const EdgeInsets.all(20),
          decoration: AppDecorations.dailySlokaCard,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  const Text(
                    'ॐ',
                    style: TextStyle(
                      fontFamily: 'NotoSerifDevanagari',
                      color: AppColors.goldLight,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      "Today's Sloka (Tap to Flip)",
                      style: TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.goldLight.withAlpha(51),
                      borderRadius: BorderRadius.circular(8),
                      border:
                          Border.all(color: AppColors.goldLight.withAlpha(77)),
                    ),
                    child: Text(
                      sloka.localizedTitle(lang),
                      style: const TextStyle(
                          color: AppColors.goldLight,
                          fontSize: 11,
                          fontWeight: FontWeight.w500),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Sanskrit text (first 2 lines) / Transliteration
              Center(
                child: Text(
                  ((lang == 'en')
                          ? sloka.transliteration
                          : sloka.localizedSanskrit(lang))
                      .split('\n')
                      .take(2)
                      .join('\n'),
                  style: (lang == 'en')
                      ? const TextStyle(
                          color: AppColors.creamWhite,
                          fontSize: 14,
                          fontStyle: FontStyle.italic,
                          height: 1.5,
                        )
                      : AppTypography.sanskritOnDark,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 14),
              const Center(
                child: Text(
                  "Tap card to read translation",
                  style: TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ),
            ],
          ),
        );

        final backCard = Container(
          padding: const EdgeInsets.all(20),
          decoration: AppDecorations.dailySlokaCard,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'ॐ',
                    style: TextStyle(
                      fontFamily: 'NotoSerifDevanagari',
                      color: AppColors.goldLight,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      sloka.localizedTitle(lang),
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Text(
                    "(Tap to Flip)",
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Translation
              Text(
                sloka.translation(lang),
                style: TextStyle(
                  color: AppColors.creamWhite.withAlpha(204),
                  fontSize: 13,
                  height: 1.5,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 10),
              // Divider
              Divider(color: AppColors.goldLight.withAlpha(77), thickness: 1),
              const SizedBox(height: 8),
              // Action row
              Row(
                children: [
                  _ActionButton(
                    icon: Icons.info_outline,
                    label: 'Details',
                    onTap: () => sloka.type == 'mantra'
                        ? context.push('/slokas/mantra/${sloka.id}')
                        : context.push('/slokas/detail/${sloka.id}'),
                  ),
                  const Spacer(),
                  const Icon(Icons.chevron_right, color: Colors.white54),
                ],
              ),
            ],
          ),
        );

        return FlipSlokaCard(
          front: frontCard,
          back: backCard,
        );
      },
    );
  }

  Widget _buildSkeleton() {
    return Container(
      height: 200,
      decoration: AppDecorations.dailySlokaCard,
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.goldLight),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.goldLight, size: 20),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.goldLight,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
