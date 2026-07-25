import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/app_providers.dart';

class PanchangDetailsSheet extends ConsumerWidget {
  const PanchangDetailsSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const PanchangDetailsSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panchangAsync = ref.watch(todayPanchangProvider);
    final isDark = ref.watch(themeModeProvider);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.creamWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border.all(color: AppColors.cardBorder, width: 1.5),
      ),
      padding: EdgeInsets.fromLTRB(
          20, 14, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: panchangAsync.when(
        loading: () => const SizedBox(
          height: 300,
          child: Center(
              child: CircularProgressIndicator(color: AppColors.primary)),
        ),
        error: (e, _) => SizedBox(
          height: 200,
          child: Center(child: Text('Error loading Panchang: $e')),
        ),
        data: (p) {
          if (p == null) {
            return const SizedBox(
              height: 200,
              child:
                  Center(child: Text('Panchang details currently unavailable')),
            );
          }

          final dateStr = DateFormat('dd MMMM yyyy, EEEE').format(p.date);

          return Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pull Handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: AppColors.warmGray.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),

                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dateStr,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textOnDark.withOpacity(0.6),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            p.tithiName.isNotEmpty
                                ? p.tithiName
                                : 'Shukla Ekadashi',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Philosopher',
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.cardBorder),
                  const SizedBox(height: 12),

                  // Attributes Grid
                  _buildAttributeRow(
                      'Tithi', '${p.tithiName} (Ends ${p.tithiEndTime})'),
                  _buildAttributeRow('Nakshatra', p.nakshatra),
                  _buildAttributeRow('Yoga', p.yoga),
                  _buildAttributeRow('Karana', p.karana),
                  _buildAttributeRow('Weekday (Vara)', p.vara),
                  const SizedBox(height: 16),

                  // Sun and Moon section
                  const Text(
                    'Sun & Moon Timings',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Philosopher',
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSunMoonTile(
                          'Sunrise', p.sunrise, Icons.wb_sunny_outlined),
                      _buildSunMoonTile('Sunset', p.sunset, Icons.wb_twilight),
                      _buildSunMoonTile(
                          'Rahu Kalam', p.rahuKalam, Icons.blur_on),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Auspicious and Inauspicious
                  const Text(
                    'Auspicious / Inauspicious Hours',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Philosopher',
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 10),
                  _buildTimeCard('Yamagandam', p.yamagandam,
                      Colors.redAccent.withOpacity(0.12)),
                  const SizedBox(height: 8),
                  _buildTimeCard('Durmuhurtam', p.durmuhurtam,
                      Colors.redAccent.withOpacity(0.12)),

                  const SizedBox(height: 24),
                ],
              ),
              // Breathing Diya (glowing lamp) on bottom-right
              const Positioned(
                bottom: 10,
                right: 10,
                child: _BreathingDiya(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAttributeRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                  color: AppColors.textOnDark.withOpacity(0.55),
                  fontSize: 13,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 13,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSunMoonTile(String label, String value, IconData icon) {
    return Container(
      width: 105,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder, width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
                color: AppColors.textOnDark.withOpacity(0.5), fontSize: 10),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
                color: AppColors.textOnDark,
                fontSize: 11,
                fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
                color: AppColors.textOnDark,
                fontSize: 13,
                fontWeight: FontWeight.w500),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: const TextStyle(
                  color: AppColors.textOnDark,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class _BreathingDiya extends StatefulWidget {
  const _BreathingDiya();

  @override
  State<_BreathingDiya> createState() => _BreathingDiyaState();
}

class _BreathingDiyaState extends State<_BreathingDiya>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glowOpacity = 0.08 + (_controller.value * 0.16);
        final scale = 1.0 + (_controller.value * 0.08);
        return Stack(
          alignment: Alignment.center,
          children: [
            // Soft glow
            Container(
              width: 54 * scale,
              height: 54 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(glowOpacity),
                    blurRadius: 12,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
            // Diya/flame icon
            Icon(
              Icons.local_fire_department,
              color: AppColors.accent,
              size: 26 * scale,
            ),
          ],
        );
      },
    );
  }
}
