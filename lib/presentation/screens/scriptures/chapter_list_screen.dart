import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import 'scripture_detail_screen.dart';

class ChapterListScreen extends ConsumerWidget {
  final String scriptureId;

  const ChapterListScreen({
    super.key,
    required this.scriptureId,
  });

  Widget _constrained(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final scriptureAsync = ref.watch(scriptureDetailProvider(scriptureId));
    final chaptersAsync = ref.watch(scriptureChaptersProvider(scriptureId));

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold, size: 20),
          onPressed: () => context.push('/scriptures/$scriptureId'),
        ),
        title: Text(
          'CHAPTERS',
          style: GoogleFonts.cinzel(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header displaying scripture name and chapter count
              scriptureAsync.when(
                loading: () => const SizedBox(height: 50),
                error: (_, __) => const SizedBox(height: 50),
                data: (scripture) {
                  if (scripture == null) return const SizedBox.shrink();
                  final totalCh =
                      ScriptureStatsHelper.getChapterCount(scriptureId);
                  final chUnit =
                      ScriptureStatsHelper.getChapterUnit(scriptureId, lang);
                  return _constrained(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          scripture.localizedTitle(lang),
                          style: GoogleFonts.cinzel(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.goldLight,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalCh $chUnit',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: AppColors.warmGray,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Divider(
                          color: AppColors.gold.withOpacity(0.3),
                          thickness: 0.8,
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                },
              ),

              // Scrollable list of chapters
              Expanded(
                child: _constrained(
                  chaptersAsync.when(
                    loading: () => const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    ),
                    error: (err, st) => Center(
                      child: Text(
                        'Error loading chapters: $err',
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                    data: (chapters) {
                      if (chapters.isEmpty) {
                        return Center(
                          child: Text(
                            lang == 'hi'
                                ? 'कोई अध्याय उपलब्ध नहीं है'
                                : lang == 'te'
                                    ? 'అధ్యాయాలు లభ్యం కాలేదు'
                                    : 'No chapters available',
                            style: const TextStyle(color: AppColors.warmGray),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: chapters.length,
                        itemBuilder: (context, index) {
                          final ch = chapters[index];
                          return Column(
                            children: [
                              ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                    vertical: 6, horizontal: 4),
                                title: Text(
                                  '${lang == 'hi' ? 'अध्याय' : lang == 'te' ? 'అధ్యాయం' : 'Chapter'} ${ch.number}',
                                  style: GoogleFonts.poppins(
                                    color: AppColors.goldLight,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  ch.localizedTitle(lang),
                                  style: GoogleFonts.philosopher(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: AppColors.gold,
                                  size: 14,
                                ),
                                onTap: () {
                                  context.push(
                                      '/scriptures/$scriptureId/chapters/${ch.id}');
                                },
                              ),
                              Divider(
                                color: AppColors.gold.withOpacity(0.2),
                                thickness: 0.8,
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 80), // spacing for bottom nav bar
            ],
          ),
        ),
      ),
    );
  }
}
