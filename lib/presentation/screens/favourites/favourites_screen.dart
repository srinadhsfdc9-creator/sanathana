import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/temple_model.dart';
import '../../../data/models/sloka_model.dart';
import '../../../data/models/scripture_model.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/temple_card.dart';
import '../../widgets/sloka_card.dart';
import '../../widgets/om_divider.dart';

// Local future providers to fetch the favorited models reactively based on the IDs
final favouriteTemplesListProvider =
    FutureProvider<List<TempleModel>>((ref) async {
  final ids = ref.watch(favouriteTemplesProvider);
  if (ids.isEmpty) return [];
  final repo = ref.read(templeRepositoryProvider);
  final futures = ids.map((id) => repo.getTempleById(id));
  final results = await Future.wait(futures);
  return results.whereType<TempleModel>().toList();
});

final favouriteSlokasListProvider =
    FutureProvider<List<SlokaModel>>((ref) async {
  final ids = ref.watch(favouriteSlokasProvider);
  if (ids.isEmpty) return [];
  final repo = ref.read(slokaRepositoryProvider);
  return repo.getSlokasByIds(ids.toList());
});

class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final isTe = lang == 'te';

    final templesAsync = ref.watch(favouriteTemplesListProvider);
    final slokasAsync = ref.watch(favouriteSlokasListProvider);
    final scripturesAsync = ref.watch(allScripturesProvider);
    final favScriptureIds = ref.watch(favouriteScripturesProvider);

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => context.go('/profile'),
        ),
        title: Text(
          isTe ? 'ఇష్టమైనవి' : 'FAVORITES',
          style: GoogleFonts.cinzel(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title subtitle
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      isTe
                          ? 'మీరు భద్రపరిచిన పవిత్ర కంటెంట్'
                          : 'Your saved sacred content',
                      style: GoogleFonts.philosopher(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: AppColors.warmGray,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: OmDivider(),
                  ),
                  const SizedBox(height: 10),

                  // ── 1. TEMPLES ──────────────────────────────────────────────
                  _buildSectionHeader(context, isTe ? 'ఆలయాలు' : 'Temples'),
                  templesAsync.when(
                    loading: () => const _SectionLoading(),
                    error: (err, _) => _SectionError(err: err.toString()),
                    data: (temples) {
                      if (temples.isEmpty) {
                        return _buildEmptyState(
                          icon: Icons.temple_hindu_outlined,
                          message: isTe
                              ? 'ఆలయాలు ఏవీ భద్రపరచబడలేదు'
                              : 'No temples saved yet',
                        );
                      }
                      return SizedBox(
                        height: 165,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: temples.length,
                          itemBuilder: (context, i) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: SizedBox(
                                width: 155,
                                child: TempleCard(
                                  temple: temples[i],
                                  lang: lang,
                                  compact: true,
                                  onTap: () =>
                                      context.push('/temples/${temples[i].id}'),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  _buildDivider(),

                  // ── 2. SCRIPTURES ───────────────────────────────────────────
                  _buildSectionHeader(
                      context, isTe ? 'గ్రంథాలు' : 'Scriptures'),
                  scripturesAsync.when(
                    loading: () => const _SectionLoading(),
                    error: (err, _) => _SectionError(err: err.toString()),
                    data: (scriptures) {
                      final favScriptures = scriptures
                          .where((s) => favScriptureIds.contains(s.id))
                          .toList();
                      if (favScriptures.isEmpty) {
                        return _buildEmptyState(
                          icon: Icons.book_outlined,
                          message: isTe
                              ? 'గ్రంథాలు ఏవీ భద్రపరచబడలేదు'
                              : 'No scriptures saved yet',
                        );
                      }
                      return SizedBox(
                        height: 130,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: favScriptures.length,
                          itemBuilder: (context, i) {
                            final s = favScriptures[i];
                            return GestureDetector(
                              onTap: () => context.push('/scriptures/${s.id}'),
                              child: Container(
                                width: 200,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: AppColors.cardBorder, width: 1.2),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(
                                      s.image,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) =>
                                          Container(color: AppColors.darkCard),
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
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            s.localizedTitle(lang),
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            s.localizedSubtitle(lang),
                                            style: GoogleFonts.inter(
                                              color: AppColors.textSecondary,
                                              fontSize: 9.5,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  _buildDivider(),

                  // ── 3. MANTRAS ──────────────────────────────────────────────
                  _buildSectionHeader(context, isTe ? 'మంత్రాలు' : 'Mantras'),
                  slokasAsync.when(
                    loading: () => const _SectionLoading(),
                    error: (err, _) => _SectionError(err: err.toString()),
                    data: (slokas) {
                      final mantras =
                          slokas.where((s) => s.type == 'mantra').toList();
                      if (mantras.isEmpty) {
                        return _buildEmptyState(
                          icon: Icons.self_improvement_outlined,
                          message: isTe
                              ? 'మంత్రాలు ఏవీ భద్రపరచబడలేదు'
                              : 'No mantras saved yet',
                        );
                      }
                      return SizedBox(
                        height: 210,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: mantras.length,
                          itemBuilder: (context, i) {
                            return Container(
                              width: 260,
                              margin: const EdgeInsets.only(right: 12),
                              child: SlokaCard(sloka: mantras[i], lang: lang),
                            );
                          },
                        ),
                      );
                    },
                  ),
                  _buildDivider(),

                  // ── 4. STOTRAMS ─────────────────────────────────────────────
                  _buildSectionHeader(
                      context, isTe ? 'స్తోత్రాలు' : 'Stotrams'),
                  slokasAsync.when(
                    loading: () => const _SectionLoading(),
                    error: (err, _) => _SectionError(err: err.toString()),
                    data: (slokas) {
                      final stotrams =
                          slokas.where((s) => s.type == 'stotram').toList();
                      if (stotrams.isEmpty) {
                        return _buildEmptyState(
                          icon: Icons.menu_book_outlined,
                          message: isTe
                              ? 'స్తోత్రాలు ఏవీ భద్రపరచబడలేదు'
                              : 'No stotrams saved yet',
                        );
                      }
                      return SizedBox(
                        height: 210,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: stotrams.length,
                          itemBuilder: (context, i) {
                            return Container(
                              width: 260,
                              margin: const EdgeInsets.only(right: 12),
                              child: SlokaCard(sloka: stotrams[i], lang: lang),
                            );
                          },
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.cinzel(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.gold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildEmptyState({required IconData icon, required String message}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: AppColors.cardBorder.withOpacity(0.5), width: 1.0),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.gold.withOpacity(0.5), size: 20),
          const SizedBox(width: 12),
          Text(
            message,
            style: GoogleFonts.philosopher(
              color: AppColors.warmGray,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: AppColors.gold.withOpacity(0.2),
      thickness: 0.8,
      height: 28,
    );
  }
}

class _SectionLoading extends StatelessWidget {
  const _SectionLoading();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}

class _SectionError extends StatelessWidget {
  final String err;
  const _SectionError({required this.err});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        'Error: $err',
        style: const TextStyle(color: Colors.redAccent, fontSize: 12),
      ),
    );
  }
}
