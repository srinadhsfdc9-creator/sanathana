import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';

class SlokaListScreen extends ConsumerWidget {
  const SlokaListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final mantrasAsync = ref.watch(mantrasProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: CustomScrollView(
              slivers: [
                // ── Header ──────────────────────────────────────────────────────
                SliverToBoxAdapter(
                  child: _buildHeader(context),
                ),

                // ── 2×2 Category Grid ────────────────────────────────────────
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  sliver: SliverToBoxAdapter(
                    child: _buildCategoryGrid(context),
                  ),
                ),

                // ── Divider ─────────────────────────────────────────────────
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  sliver: SliverToBoxAdapter(
                    child: Divider(
                        color: AppColors.gold.withOpacity(0.3), thickness: 0.8),
                  ),
                ),

                // ── Today's Featured Mantra ──────────────────────────────────
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: _buildSectionHeader('Today\'s Featured Mantra',
                        Icons.auto_awesome_outlined),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  sliver: SliverToBoxAdapter(
                    child: mantrasAsync.when(
                      loading: () => _featuredMantraShimmer(),
                      error: (_, __) => _featuredMantraCard(
                        context,
                        'mantra_003_gayatri',
                        'Gayatri Mantra',
                        'ॐ भूर्भुवः स्वः',
                        'The primordial Vedic mantra for wisdom & light.',
                        lang,
                      ),
                      data: (mantras) {
                        final m = mantras.isNotEmpty ? mantras.first : null;
                        return m == null
                            ? const SizedBox()
                            : _featuredMantraCard(
                                context,
                                m.id,
                                m.localizedTitle(lang),
                                m.localizedSanskrit(lang).split('\n').first,
                                m.translation(lang),
                                lang,
                              );
                      },
                    ),
                  ),
                ),

                // ── Divider ─────────────────────────────────────────────────
                SliverPadding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  sliver: SliverToBoxAdapter(
                    child: Divider(
                        color: AppColors.gold.withOpacity(0.3), thickness: 0.8),
                  ),
                ),

                // ── Daily Spiritual Practice ─────────────────────────────────
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: _buildSectionHeader(
                        'Daily Spiritual Practice', Icons.wb_sunny_outlined),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                  sliver: SliverToBoxAdapter(
                    child: _buildDailySadhana(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A0A00),
            Colors.black,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.gold.withOpacity(0.15),
                  border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                ),
                child: const Text('🕉', style: TextStyle(fontSize: 20)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Devotional',
                    style: GoogleFonts.cinzel(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.goldLight,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Text(
                    'Strengthen Your Daily Sadhana',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: AppColors.warmGray,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context) {
    final categories = [
      (
        'Mantras',
        'Sacred chants for daily meditation',
        Icons.self_improvement,
        AppColors.gold,
        '/slokas/category/mantras',
        '51 Mantras',
        'assets/images/hero_krishna_new.jpg',
      ),
      (
        'Stotrams',
        'Devotional hymns of the divine',
        Icons.local_florist_outlined,
        const Color(0xFFE88B6A),
        '/slokas/category/stotrams',
        '29 Stotrams',
        'assets/images/hero_kailash_shiva.png',
      ),
    ];

    return Row(
      children: [
        Expanded(
          child: _buildCategoryCard(
            context,
            categories[0].$1,
            categories[0].$2,
            categories[0].$3,
            categories[0].$4,
            categories[0].$5,
            categories[0].$6,
            categories[0].$7,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildCategoryCard(
            context,
            categories[1].$1,
            categories[1].$2,
            categories[1].$3,
            categories[1].$4,
            categories[1].$5,
            categories[1].$6,
            categories[1].$7,
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    String route,
    String count,
    String bgImage,
  ) {
    return GestureDetector(
      onTap: () => context.go(route),
      child: Container(
        height: 125,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.cardBorder, width: 1.2),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19.0),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                bgImage,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.85),
                    ],
                    stops: const [0.3, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(icon, color: color, size: 18),
                        ),
                        Text(
                          count,
                          style: GoogleFonts.poppins(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: GoogleFonts.inter(
                            fontSize: 9,
                            color: AppColors.warmGray,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.gold, size: 16),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.cinzel(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _featuredMantraShimmer() {
    return Container(
      height: 130,
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: const Center(
        child: CircularProgressIndicator(color: AppColors.gold, strokeWidth: 2),
      ),
    );
  }

  Widget _featuredMantraCard(BuildContext context, String id, String title,
      String sanskrit, String meaning, String lang) {
    return GestureDetector(
      onTap: () => context.push('/slokas/detail/$id'),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.cardBorder, width: 1.2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                  ),
                  child: Text(
                    'Chant Now →',
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: AppColors.gold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              sanskrit,
              style: TextStyle(
                fontFamily: (lang == 'hi' || lang == 'sa')
                    ? 'NotoSerifDevanagari'
                    : null,
                fontSize: 15,
                color: AppColors.gold,
                height: 1.6,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            Text(
              meaning,
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.warmGray,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailySadhana(BuildContext context) {
    final practices = [
      (
        Icons.wb_sunny_outlined,
        'Morning Chant',
        'Start with Om or Gayatri Mantra',
        AppColors.gold
      ),
      (
        Icons.self_improvement,
        'Meditation',
        'Sit quietly for 10 minutes with mantra japa',
        const Color(0xFF8BE8C8)
      ),
      (
        Icons.nightlight_outlined,
        'Evening Prayer',
        'Recite a stotram at sunset',
        const Color(0xFFE88B6A)
      ),
    ];

    return Column(
      children: practices.map((p) {
        final (icon, title, desc, color) = p;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      desc,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.warmGray,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
