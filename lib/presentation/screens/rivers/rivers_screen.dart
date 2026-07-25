import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';
import '../../../data/models/river_model.dart';
import '../../providers/app_providers.dart';
import '../../widgets/om_divider.dart';

final _riversProvider = FutureProvider<List<RiverModel>>((ref) async {
  final snap = await FirebaseFirestore.instance.collection('rivers').get();
  return snap.docs.map(RiverModel.fromFirestore).toList();
});

class RiversScreen extends ConsumerWidget {
  const RiversScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final riversAsync = ref.watch(_riversProvider);
    final lang = ref.watch(languageProvider);
    final isDark = ref.watch(themeModeProvider);

    return DecoratedBox(
      decoration: isDark
          ? AppDecorations.darkPageBackground
          : AppDecorations.pageBackground,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text(
            'Sacred Rivers',
            style: TextStyle(
              fontFamily: 'Cinzel',
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor:
              isDark ? AppColors.textOnDark : AppColors.textPrimary,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1.0),
            child: Container(
              color: (isDark ? AppColors.gold : AppColors.primary)
                  .withOpacity(0.15),
              height: 1.0,
            ),
          ),
        ),
        body: riversAsync.when(
          loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary)),
          error: (e, _) => Center(
            child: Text(
              'Error: $e',
              style: TextStyle(
                  color: isDark ? AppColors.textOnDark : AppColors.textPrimary),
            ),
          ),
          data: (rivers) => ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: rivers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (_, i) =>
                _RiverCard(river: rivers[i], lang: lang, isDark: isDark),
          ),
        ),
      ),
    );
  }
}

class _RiverCard extends StatelessWidget {
  final RiverModel river;
  final String lang;
  final bool isDark;

  const _RiverCard({
    required this.river,
    required this.lang,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark
        ? AppColors.darkCard.withOpacity(0.65)
        : AppColors.creamWhite.withOpacity(0.9);
    final borderColor =
        isDark ? AppColors.gold.withOpacity(0.25) : AppColors.cardBorder;
    final textColor = isDark ? AppColors.textOnDark : AppColors.textPrimary;
    final subtitleColor = isDark ? AppColors.warmGray : AppColors.textSecondary;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: borderColor, width: 1.2),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: borderColor, width: 1.2),
          ),
          backgroundColor: cardBg,
          collapsedBackgroundColor: cardBg,
          iconColor: isDark ? AppColors.primary : AppColors.accent,
          collapsedIconColor: isDark ? AppColors.primary : AppColors.accent,
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (isDark ? AppColors.primary : AppColors.info)
                  .withOpacity(0.12),
            ),
            child: Icon(
              Icons.water,
              color: isDark ? AppColors.primary : AppColors.info,
              size: 20,
            ),
          ),
          title: Text(
            river.localizedName(lang),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              fontFamily: 'Philosopher',
              color: textColor,
            ),
          ),
          subtitle: Text(
            river.states.join(', '),
            style: TextStyle(
              fontSize: 12,
              color: subtitleColor,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const OmDivider(),
                  const SizedBox(height: 12),
                  Text(
                    river.description[lang] ?? river.description['en'] ?? '',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.6,
                      color: textColor.withOpacity(0.9),
                    ),
                  ),
                  if (river.origin.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _InfoRow('Origin', river.origin, isDark: isDark),
                  ],
                  if (river.length.isNotEmpty)
                    _InfoRow('Length', river.length, isDark: isDark),
                  if (river.pushkaram != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.primary.withOpacity(0.08)
                            : AppColors.gold.withAlpha(26),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? AppColors.primary.withOpacity(0.25)
                              : AppColors.gold.withAlpha(77),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.brightness_high,
                                color: isDark
                                    ? AppColors.primary
                                    : AppColors.goldDark,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Pushkaram',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: isDark
                                      ? AppColors.primary
                                      : AppColors.goldDark,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Next: ${river.pushkaram!.nextYear}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            river.pushkaram!.description,
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark
                                  ? textColor.withOpacity(0.7)
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (river.ghats.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Major Ghats',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        fontFamily: 'Philosopher',
                        color:
                            isDark ? AppColors.primary : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    ...river.ghats.map((g) => Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.02)
                                : Colors.black.withOpacity(0.01),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.place,
                              color:
                                  isDark ? AppColors.primary : AppColors.accent,
                              size: 16,
                            ),
                            title: Text(
                              g.name,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: textColor,
                              ),
                            ),
                            subtitle: Text(
                              g.significance,
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark
                                    ? textColor.withOpacity(0.6)
                                    : AppColors.textSecondary,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 0),
                            dense: true,
                          ),
                        )),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  const _InfoRow(this.label, this.value, {required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text('$label: ',
              style: TextStyle(
                  color: isDark ? AppColors.warmGray : AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                  fontSize: 12)),
          Expanded(
              child: Text(value,
                  style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? AppColors.textOnDark
                          : AppColors.textPrimary))),
        ],
      ),
    );
  }
}
