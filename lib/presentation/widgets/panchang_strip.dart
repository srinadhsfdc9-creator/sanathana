import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../providers/app_providers.dart';
import 'panchang_details_sheet.dart';

class PanchangStrip extends ConsumerWidget {
  const PanchangStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panchangAsync = ref.watch(todayPanchangProvider);
    final isDark = ref.watch(themeModeProvider);

    return panchangAsync.when(
      loading: () => _buildStrip([
        _Pill('Tithi', '...'),
        _Pill('Nakshatra', '...'),
        _Pill('Vara', '...'),
      ], context, isDark),
      error: (_, __) => const SizedBox.shrink(),
      data: (p) {
        if (p == null) return const SizedBox.shrink();
        return _buildStrip([
          _Pill('Tithi',
              p.tithiName.isNotEmpty ? p.tithiName : 'Shukla Ekadashi'),
          _Pill('Nakshatra', p.nakshatra),
          _Pill('Yoga', p.yoga),
          _Pill('Vara', p.vara),
          _Pill('Sunrise', p.sunrise),
          _Pill('Sunset', p.sunset),
        ], context, isDark);
      },
    );
  }

  Widget _buildStrip(List<_Pill> pills, BuildContext context, bool isDark) {
    return GestureDetector(
      onTap: () => PanchangDetailsSheet.show(context),
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Panchang & Auspicious Hours',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Philosopher',
                  color: AppColors.primary,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Full Details',
                    style: TextStyle(
                        fontSize: 10,
                        color: AppColors.goldLight,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 2),
                  Icon(Icons.arrow_forward_ios,
                      size: 8, color: AppColors.goldLight),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: pills.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final pill = pills[i];
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.creamSurface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.cardBorder, width: 1.2),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${pill.label}: ',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.warmGray,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        pill.value,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.textOnDark
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill {
  final String label;
  final String value;
  const _Pill(this.label, this.value);
}
