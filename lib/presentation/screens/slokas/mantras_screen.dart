import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/sloka_image_helper.dart';
import '../../../data/models/mantra_model.dart';
import '../../providers/app_providers.dart';

class MantrasScreen extends ConsumerWidget {
  const MantrasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mantrasAsync = ref.watch(mantrasProvider);
    final lang = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: mantrasAsync.when(
            loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.gold)),
            error: (e, _) => Center(
                child: Text('Error: $e',
                    style: const TextStyle(color: Colors.white))),
            data: (mantras) => _buildBody(context, lang, mantras),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context, String lang, List<MantraModel> mantras) {
    // Group mantras by type/tag
    final popular = mantras
        .where((m) => ['moola', 'mahamantra'].contains(m.type))
        .take(6)
        .toList();
    final morning = mantras
        .where((m) => m.tags
            .any((t) => ['gayatri', 'vedic', 'shanti', 'guru'].contains(t)))
        .take(6)
        .toList();
    final protection = mantras
        .where((m) => m.tags
            .any((t) => ['protection', 'hanuman', 'narasimha'].contains(t)))
        .take(6)
        .toList();
    final prosperity = mantras
        .where((m) => m.tags.any(
            (t) => ['wealth', 'lakshmi', 'kubera', 'prosperity'].contains(t)))
        .take(6)
        .toList();
    final wisdom = mantras
        .where((m) =>
            m.tags.any((t) => ['wisdom', 'knowledge', 'saraswati'].contains(t)))
        .take(6)
        .toList();
    final featured = mantras.firstWhere(
      (m) => m.id == 'mantra_003_gayatri',
      orElse: () => mantras.first,
    );

    return CustomScrollView(
      slivers: [
        // ── Hero Banner ────────────────────────────────────────────────
        SliverToBoxAdapter(child: _buildHero(context)),

        // ── Title ──────────────────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lang == 'te' ? 'మంత్రాలు' : 'Mantras',
                  style: GoogleFonts.cinzel(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldLight,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sacred chants for daily meditation & energy',
                  style: GoogleFonts.inter(
                      fontSize: 12, color: AppColors.warmGray),
                ),
              ],
            ),
          ),
        ),

        _buildDivider(),

        // ── Featured Mantra ───────────────────────────────────────────
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(
            child: _buildSectionHeader('Featured Mantra', Icons.star_outline),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          sliver: SliverToBoxAdapter(
            child: _buildFeaturedCard(context, featured, lang),
          ),
        ),

        _buildDivider(),

        // ── Popular Mantras ───────────────────────────────────────────
        if (popular.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child:
                    _buildSectionHeader('Popular Mantras', Icons.trending_up)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildMantraCard(context, popular[i], lang),
                childCount: popular.length,
              ),
            ),
          ),
          _buildDivider(),
        ],

        // ── Morning Mantras ───────────────────────────────────────────
        if (morning.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                    'Morning Mantras', Icons.wb_sunny_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildMantraCard(context, morning[i], lang),
                childCount: morning.length,
              ),
            ),
          ),
          _buildDivider(),
        ],

        // ── Protection Mantras ────────────────────────────────────────
        if (protection.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                    'Protection Mantras', Icons.shield_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildMantraCard(context, protection[i], lang),
                childCount: protection.length,
              ),
            ),
          ),
          _buildDivider(),
        ],

        // ── Prosperity Mantras ────────────────────────────────────────
        if (prosperity.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                    'Prosperity Mantras', Icons.monetization_on_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildMantraCard(context, prosperity[i], lang),
                childCount: prosperity.length,
              ),
            ),
          ),
          _buildDivider(),
        ],

        // ── Wisdom Mantras ────────────────────────────────────────────
        if (wisdom.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _buildSectionHeader(
                    'Wisdom Mantras', Icons.lightbulb_outline)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => _buildMantraCard(context, wisdom[i], lang),
                childCount: wisdom.length,
              ),
            ),
          ),
        ] else
          const SliverPadding(padding: EdgeInsets.only(bottom: 100)),
      ],
    );
  }

  Widget _buildHero(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      margin: EdgeInsets.only(
        top: topPadding + 8,
        left: 16,
        right: 16,
        bottom: 8,
      ),
      height: isMobile ? 200 : 380,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/hero_krishna_new.jpg',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1A0A00), Color(0xFF2A1000)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                    stops: const [0.5, 1.0],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    if (context.canPop())
                      context.pop();
                    else
                      context.go('/slokas');
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverPadding _buildDivider() => SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        sliver: SliverToBoxAdapter(
          child:
              Divider(color: AppColors.gold.withOpacity(0.25), thickness: 0.7),
        ),
      );

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.gold, size: 15),
        const SizedBox(width: 8),
        Text(
          title,
          style: GoogleFonts.cinzel(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCard(BuildContext context, MantraModel m, String lang) {
    return GestureDetector(
      onTap: () => context.push('/slokas/detail/${m.id}'),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.gold.withOpacity(0.4)),
          gradient: LinearGradient(
            colors: [AppColors.gold.withOpacity(0.12), AppColors.darkCard],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    m.localizedTitle(lang),
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.gold.withOpacity(0.4)),
                  ),
                  child: Text('View →',
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.gold)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              m.localizedSanskrit(lang).split('\n').take(2).join('\n'),
              style: TextStyle(
                fontFamily: (lang == 'hi' || lang == 'sa')
                    ? 'NotoSerifDevanagari'
                    : null,
                fontSize: 14,
                color: AppColors.gold,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              m.translation(lang),
              style: GoogleFonts.inter(
                fontSize: 11,
                color: AppColors.warmGray,
                fontStyle: FontStyle.italic,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children: [
                _chip(m.deity, AppColors.gold),
                _chip(m.type, const Color(0xFF8BE8C8)),
                if (m.chantCount > 0)
                  _chip('${m.chantCount}× Chants', const Color(0xFFE88B6A)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMantraCard(BuildContext context, MantraModel m, String lang) {
    final imagePath = SlokaImageHelper.resolve(m.deityCategory ?? m.deity);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        onTap: () => context.push('/slokas/detail/${m.id}'),
        child: Container(
          height: 110,
          decoration: BoxDecoration(
            color: AppColors.darkCard, // Rich Charcoal (#141414)
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              // Deity Image
              SizedBox(
                width: 110,
                height: 110,
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.black26,
                    child: const Icon(Icons.self_improvement,
                        color: AppColors.gold, size: 24),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              // Details
              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.localizedTitle(lang),
                            style: GoogleFonts.poppins(
                              color: AppColors.goldLight,
                              fontSize: 14.5,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              const Icon(Icons.self_improvement,
                                  color: AppColors.accent, size: 12),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  m.deity,
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (m.chantCount > 0)
                            Text(
                              '${m.chantCount}× Chants',
                              style: GoogleFonts.inter(
                                color: AppColors.gold,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          else
                            const SizedBox(),
                          Text(
                            'Explore →',
                            style: GoogleFonts.poppins(
                              color: AppColors.gold,
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.35)),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
            fontSize: 9, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }
}
