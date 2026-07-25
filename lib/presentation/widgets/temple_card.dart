import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/temple_image_helper.dart';
import '../../data/models/temple_model.dart';
import '../providers/app_providers.dart';
import 'deity_chip.dart';
import 'network_badge.dart';
import 'animations/premium_animations.dart';

class TempleCard extends ConsumerWidget {
  final TempleModel temple;
  final String lang;
  final VoidCallback onTap;
  final bool compact;

  const TempleCard({
    super.key,
    required this.temple,
    required this.lang,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeProvider);

    // Resolve image: use primaryImageUrl from Firestore if available,
    // otherwise fall back to a local AI-generated asset.
    final firestoreUrl = temple.primaryImageUrl;
    final localAsset = TempleImageHelper.resolve(temple.id, temple.network);

    return FloatingCardWrapper(
      index: temple.id.hashCode,
      child: TiltCardWrapper(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.creamWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.cardBorder, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDark ? 0.45 : 0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Image Section ──────────────────────────────────────
                if (compact)
                  SizedBox(
                    height: 68,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _buildImage(firestoreUrl, localAsset, isDark),
                        // Gradient overlay
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.65),
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Network badge top-right
                        if (temple.network != 'other')
                          Positioned(
                            top: 6,
                            right: 6,
                            child: NetworkBadge(
                              network: temple.network,
                              index: temple.networkIndex,
                            ),
                          ),
                      ],
                    ),
                  )
                else
                  Expanded(
                    flex: 3,
                    child: SizedBox(
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          _buildImage(firestoreUrl, localAsset, isDark),
                          // Gradient overlay
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.65),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Network badge top-right
                          if (temple.network != 'other')
                            Positioned(
                              top: 8,
                              right: 8,
                              child: NetworkBadge(
                                network: temple.network,
                                index: temple.networkIndex,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                // ── Info Section ───────────────────────────────────────
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        temple.localizedName(lang),
                        style: TextStyle(
                          fontSize: compact ? 12 : 13,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Philosopher',
                          color: isDark
                              ? AppColors.textOnDark
                              : AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          DeityChip(
                              category: temple.deityCategory, small: true),
                          const Spacer(),
                          Expanded(
                            child: Text(
                              temple.location.state,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                                color: AppColors.warmGray,
                              ),
                              textAlign: TextAlign.end,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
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

  Widget _buildImage(String? firestoreUrl, String localAsset, bool isDark) {
    // If Firestore has a valid network URL, try it first with localAsset as error fallback
    if (firestoreUrl != null &&
        firestoreUrl.isNotEmpty &&
        !firestoreUrl.startsWith('assets/')) {
      return CachedNetworkImage(
        imageUrl: firestoreUrl,
        fit: BoxFit.cover,
        placeholder: (_, __) => Image.asset(localAsset, fit: BoxFit.cover),
        errorWidget: (_, __, ___) => Image.asset(localAsset, fit: BoxFit.cover),
      );
    }

    // If Firestore has an asset path, use it
    if (firestoreUrl != null && firestoreUrl.startsWith('assets/')) {
      return Image.asset(firestoreUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              Image.asset(localAsset, fit: BoxFit.cover));
    }

    // Use local AI-generated asset
    return Image.asset(
      localAsset,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        color: AppColors.primary.withOpacity(0.12),
        child: const Center(
          child: Icon(Icons.temple_hindu, color: AppColors.primary, size: 36),
        ),
      ),
    );
  }
}
