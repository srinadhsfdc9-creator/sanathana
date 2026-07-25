import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/hero_banners.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';
import '../../providers/app_providers.dart';
import '../../widgets/animations/premium_animations.dart';

class HeroBannerPickerScreen extends ConsumerStatefulWidget {
  const HeroBannerPickerScreen({super.key});

  @override
  ConsumerState<HeroBannerPickerScreen> createState() =>
      _HeroBannerPickerScreenState();
}

class _HeroBannerPickerScreenState
    extends ConsumerState<HeroBannerPickerScreen> {
  // Local preview state — what we're currently hovering in the grid
  late String _previewId;

  @override
  void initState() {
    super.initState();
    // Start preview on first selected banner
    final selected = ref.read(heroBannerProvider);
    _previewId = selected.isNotEmpty
        ? kAllHeroBanners
            .firstWhere(
              (b) => selected.contains(b.id),
              orElse: () => kAllHeroBanners.first,
            )
            .id
        : kAllHeroBanners.first.id;
  }

  HeroBanner get _previewBanner =>
      kAllHeroBanners.firstWhere((b) => b.id == _previewId);

  @override
  Widget build(BuildContext context) {
    final selectedIds = ref.watch(heroBannerProvider);
    final notifier = ref.read(heroBannerProvider.notifier);
    final selectedCount = selectedIds.length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: DecoratedBox(
        decoration: AppDecorations.darkPageBackground,
        child: Column(
          children: [
            // ── Live Preview (top 38%) ───────────────────────────────────────────
            _LivePreview(banner: _previewBanner, selectedCount: selectedCount),

            // ── Subtitle bar ─────────────────────────────────────────────────────
            _SubtitleBar(selectedCount: selectedCount),

            // ── Banner Grid ──────────────────────────────────────────────────────
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 100),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.72,
                ),
                itemCount: kAllHeroBanners.length,
                itemBuilder: (context, i) {
                  final banner = kAllHeroBanners[i];
                  final isSelected = selectedIds.contains(banner.id);
                  final isPreviewing = _previewId == banner.id;

                  return TiltCardWrapper(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _previewId = banner.id);
                        notifier.toggle(banner.id);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? banner.accentColor
                                : isPreviewing
                                    ? AppColors.gold.withOpacity(0.65)
                                    : Colors.white.withOpacity(0.08),
                            width: isSelected ? 2.5 : 1.2,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: banner.accentColor.withOpacity(0.45),
                                    blurRadius: 12,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            // Thumbnail
                            Image.asset(
                              banner.assetPath,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Image.asset(
                                banner.fallbackAsset,
                                fit: BoxFit.cover,
                              ),
                            ),

                            // Gradient overlay
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.72),
                                  ],
                                  stops: const [0.35, 1.0],
                                ),
                              ),
                            ),

                            // Title + mood
                            Positioned(
                              bottom: 8,
                              left: 8,
                              right: 28,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    banner.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Philosopher',
                                      shadows: [
                                        Shadow(
                                            color: Colors.black54,
                                            blurRadius: 4),
                                      ],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    banner.mood,
                                    style: TextStyle(
                                      color: banner.accentColor,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),

                            // Tag pill (top left)
                            Positioned(
                              top: 6,
                              left: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: banner.accentColor.withOpacity(0.22),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: banner.accentColor.withOpacity(0.5),
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  banner.tag,
                                  style: TextStyle(
                                    color: banner.accentColor,
                                    fontSize: 7,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ),

                            // Checkmark (top right)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: isSelected
                                    ? Container(
                                        key: const ValueKey('checked'),
                                        width: 22,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: banner.accentColor,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Colors.black,
                                          size: 14,
                                        ),
                                      )
                                    : Container(
                                        key: const ValueKey('unchecked'),
                                        width: 22,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.black38,
                                          border: Border.all(
                                            color: Colors.white30,
                                            width: 1.2,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // ── Floating Done button ─────────────────────────────────────────────────
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _DoneButton(
        selectedCount: selectedCount,
        onDone: () => Navigator.of(context).pop(),
        onSelectAll: () => notifier.setAll(
          kAllHeroBanners.map((b) => b.id).toSet(),
        ),
        onReset: () => notifier.setAll(kDefaultHeroBannerIds),
      ),
    );
  }
}

// ── Live Preview Widget ────────────────────────────────────────────────────────
class _LivePreview extends StatelessWidget {
  final HeroBanner banner;
  final int selectedCount;

  const _LivePreview({required this.banner, required this.selectedCount});

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: SizedBox(
        key: ValueKey(banner.id),
        height: topPad + 220,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Banner image
            Image.asset(
              banner.assetPath,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Image.asset(banner.fallbackAsset, fit: BoxFit.cover),
            ),

            // Gradient
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.35),
                    Colors.black.withOpacity(0.65),
                    AppColors.darkBg.withOpacity(0.9),
                  ],
                  stops: const [0.0, 0.6, 1.0],
                ),
              ),
            ),

            // Back button + title
            Positioned(
              top: topPad + 8,
              left: 8,
              right: 16,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white, size: 20),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const Expanded(
                    child: Text(
                      'HOME HERO BANNER',
                      style: TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Banner details at bottom of preview
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: banner.accentColor.withOpacity(0.22),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: banner.accentColor.withOpacity(0.6), width: 1),
                    ),
                    child: Text(
                      banner.tag,
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: banner.accentColor,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    banner.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Philosopher',
                      color: Colors.white,
                      shadows: [Shadow(color: Colors.black45, blurRadius: 8)],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    banner.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                      fontStyle: FontStyle.italic,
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

// ── Subtitle bar ──────────────────────────────────────────────────────────────
class _SubtitleBar extends StatelessWidget {
  final int selectedCount;
  const _SubtitleBar({required this.selectedCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: AppColors.darkSurface.withOpacity(0.65),
      child: Row(
        children: [
          const Icon(Icons.wallpaper, color: AppColors.primary, size: 18),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Tap to select banners for your carousel',
              style: TextStyle(
                color: AppColors.textOnDark,
                fontSize: 12,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.primary.withOpacity(0.5)),
            ),
            child: Text(
              '$selectedCount selected',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Done / Action Button ──────────────────────────────────────────────────────
class _DoneButton extends StatelessWidget {
  final int selectedCount;
  final VoidCallback onDone;
  final VoidCallback onSelectAll;
  final VoidCallback onReset;

  const _DoneButton({
    required this.selectedCount,
    required this.onDone,
    required this.onSelectAll,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.darkCard.withOpacity(0.75),
            borderRadius: BorderRadius.circular(20),
            border:
                Border.all(color: AppColors.gold.withOpacity(0.35), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Reset
              TextButton(
                onPressed: onReset,
                child: const Text(
                  'Reset',
                  style: TextStyle(color: AppColors.warmGray, fontSize: 12),
                ),
              ),
              const SizedBox(width: 4),
              // Select All
              TextButton(
                onPressed: onSelectAll,
                child: const Text(
                  'All',
                  style: TextStyle(color: AppColors.goldLight, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              // Apply
              GestureDetector(
                onTap: onDone,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.gold],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Text(
                    'Apply ($selectedCount)',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
