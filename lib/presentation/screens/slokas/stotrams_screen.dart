import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/sloka_image_helper.dart';
import '../../../data/models/stotram_model.dart';
import '../../providers/app_providers.dart';

class StotramsScreen extends ConsumerWidget {
  const StotramsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stotramsAsync = ref.watch(stotramsProvider);
    final lang = ref.watch(languageProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: stotramsAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.gold)),
        error: (e, _) => Center(
            child:
                Text('Error: $e', style: const TextStyle(color: Colors.white))),
        data: (stotrams) => _buildBody(context, lang, stotrams),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context, String lang, List<StotramModel> stotrams) {
    final featured = stotrams.isNotEmpty ? stotrams.first : null;
    final shiva = stotrams.where((s) => s.deityCategory == 'shiva').toList();
    final vishnu = stotrams.where((s) => s.deityCategory == 'vishnu').toList();
    final devi = stotrams.where((s) => s.deityCategory == 'devi').toList();
    final hanuman =
        stotrams.where((s) => s.deityCategory == 'hanuman').toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildHero(context)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lang == 'te' ? 'స్తోత్రాలు' : 'Stotrams',
                  style: GoogleFonts.cinzel(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldLight,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text('Devotional hymns praising the divine virtues',
                    style: GoogleFonts.inter(
                        fontSize: 12, color: AppColors.warmGray)),
              ],
            ),
          ),
        ),
        _divider(),
        if (featured != null) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _sectionHeader('Featured Stotram', Icons.star_outline)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            sliver: SliverToBoxAdapter(
                child: _featuredCard(context, featured, lang)),
          ),
          _divider(),
        ],
        if (shiva.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _sectionHeader(
                    'Shiva Stotrams', Icons.brightness_3_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: _stotramList(context, shiva, lang),
          ),
          _divider(),
        ],
        if (vishnu.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _sectionHeader(
                    'Vishnu Stotrams', Icons.local_florist_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: _stotramList(context, vishnu, lang),
          ),
          _divider(),
        ],
        if (devi.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _sectionHeader(
                    'Devi Stotrams', Icons.auto_awesome_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: _stotramList(context, devi, lang),
          ),
          _divider(),
        ],
        if (hanuman.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverToBoxAdapter(
                child: _sectionHeader(
                    'Hanuman Stotrams', Icons.flash_on_outlined)),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 100),
            sliver: _stotramList(context, hanuman, lang),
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
              'assets/images/hero_kailash_shiva.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0A001A), Color(0xFF1A0030)],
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

  SliverPadding _divider() => SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        sliver: SliverToBoxAdapter(
          child:
              Divider(color: AppColors.gold.withOpacity(0.25), thickness: 0.7),
        ),
      );

  Widget _sectionHeader(String title, IconData icon) => Row(
        children: [
          Icon(icon, color: AppColors.gold, size: 15),
          const SizedBox(width: 8),
          Text(title,
              style: GoogleFonts.cinzel(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldLight,
                  letterSpacing: 0.5)),
        ],
      );

  Widget _featuredCard(BuildContext context, StotramModel s, String lang) {
    return GestureDetector(
      onTap: () => context.push('/slokas/detail/${s.id}'),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE88B6A).withOpacity(0.4)),
          gradient: LinearGradient(
            colors: [
              const Color(0xFFE88B6A).withOpacity(0.1),
              AppColors.darkCard
            ],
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
                  child: Text(s.localizedTitle(lang),
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE88B6A).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: const Color(0xFFE88B6A).withOpacity(0.4)),
                  ),
                  child: Text('View →',
                      style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFE88B6A))),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              s.localizedSanskrit(lang).split('\n').take(2).join('\n'),
              style: TextStyle(
                  fontFamily: (lang == 'hi' || lang == 'sa')
                      ? 'NotoSerifDevanagari'
                      : null,
                  fontSize: 13,
                  color: AppColors.gold,
                  height: 1.7),
            ),
            const SizedBox(height: 8),
            Text(s.translation(lang),
                style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.warmGray,
                    fontStyle: FontStyle.italic),
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              children: [
                _chip(s.deity, AppColors.gold),
                _chip(s.deityCategory, const Color(0xFFE88B6A)),
                if (s.readingTimeMinutes != null)
                  _chip('${s.readingTimeMinutes} min', const Color(0xFF8BE8C8)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  SliverList _stotramList(
      BuildContext context, List<StotramModel> list, String lang) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (ctx, i) {
          final s = list[i];
          final imagePath = SlokaImageHelper.resolve(s.deityCategory);
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: GestureDetector(
              onTap: () => context.push('/slokas/detail/${s.id}'),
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
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  s.localizedTitle(lang),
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
                                    const Icon(Icons.local_florist,
                                        color: AppColors.accent, size: 12),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        s.deity,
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
                                if (s.readingTimeMinutes != null)
                                  Text(
                                    '${s.readingTimeMinutes} min',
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
        },
        childCount: list.length,
      ),
    );
  }

  Widget _chip(String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Text(label,
            style: GoogleFonts.poppins(
                fontSize: 9, fontWeight: FontWeight.bold, color: color)),
      );
}
