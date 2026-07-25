import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/scripture_model.dart';
import '../../providers/app_providers.dart';
import '../../widgets/animations/ambient_particles.dart';

class ChapterReadingScreen extends ConsumerStatefulWidget {
  final String scriptureId;
  final String chapterId;

  const ChapterReadingScreen({
    super.key,
    required this.scriptureId,
    required this.chapterId,
  });

  @override
  ConsumerState<ChapterReadingScreen> createState() => _ChapterReadingScreenState();
}

class _ChapterReadingScreenState extends ConsumerState<ChapterReadingScreen> {
  bool _isExpanded = false;

  Widget _constrained(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: child,
      ),
    );
  }

  // Format conversational text (Telugu words in bold/gold)
  Widget _buildConversationalText(String text) {
    final RegExp exp = RegExp(r'\*\*(.*?)\*\*');
    final Iterable<RegExpMatch> matches = exp.allMatches(text);
    
    if (matches.isEmpty) {
      return Text(
        text,
        style: GoogleFonts.inter(
          color: AppColors.creamWhite.withValues(alpha: 0.9),
          fontSize: 14.5,
          height: 1.6,
        ),
      );
    }

    final List<TextSpan> spans = [];
    int start = 0;
    for (RegExpMatch match in matches) {
      if (match.start > start) {
        spans.add(TextSpan(text: text.substring(start, match.start)));
      }
      spans.add(TextSpan(
        text: match.group(1)!,
        style: GoogleFonts.poppins(
          color: AppColors.gold,
          fontWeight: FontWeight.bold,
        ),
      ));
      start = match.end;
    }
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }

    return RichText(
      text: TextSpan(
        style: GoogleFonts.inter(
          color: AppColors.creamWhite.withValues(alpha: 0.9),
          fontSize: 14.5,
          height: 1.6,
        ),
        children: spans,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(languageProvider);
    final chaptersAsync = ref.watch(scriptureChaptersProvider(widget.scriptureId));

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold, size: 20),
          onPressed: () => context.push('/scriptures/${widget.scriptureId}/chapters'),
        ),
        title: Text(
          'EPIC WISDOM',
          style: GoogleFonts.cinzel(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.goldLight,
            letterSpacing: 1.5,
          ),
        ),
      ),
      body: Stack(
        children: [
          const AmbientParticlesBackground(),
          SafeArea(
            child: chaptersAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (err, st) => Center(
                child: Text(
                  'Error loading lesson: $err',
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
              data: (chapters) {
                ScriptureChapter? chapter;
                for (final ch in chapters) {
                  if (ch.id == widget.chapterId) {
                    chapter = ch;
                    break;
                  }
                }

                if (chapter == null) {
                  return const Center(
                    child: Text(
                      'Lesson not found.',
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    const SizedBox(height: 12),
                    _constrained(
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.darkSurface.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.3),
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // 1. The Heading
                            Text(
                              chapter.localizedTitle(lang),
                              textAlign: TextAlign.center,
                              style: GoogleFonts.philosopher(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColors.goldLight,
                              ),
                            ),
                            const SizedBox(height: 20),

                            // 2. The Backstory (Context)
                            if (chapter.localizedStoryContext(lang).isNotEmpty) ...[
                              Row(
                                children: [
                                  const Icon(Icons.menu_book, color: AppColors.goldLight, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'The Backstory',
                                    style: GoogleFonts.philosopher(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.goldLight,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildConversationalText(chapter.localizedStoryContext(lang)),
                              const SizedBox(height: 24),
                            ],

                            // 3. The Core Sloka
                            if (chapter.localizedFormalQuote(lang).isNotEmpty) ...[
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: AppColors.gold.withValues(alpha: 0.05),
                                  border: const Border(
                                    left: BorderSide(color: AppColors.gold, width: 4),
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  chapter.localizedFormalQuote(lang),
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontStyle: FontStyle.italic,
                                    color: AppColors.creamWhite,
                                    height: 1.6,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],

                            // 4. Meaning & Life Lesson
                            if (chapter.localizedDetailedSummary(lang).isNotEmpty) ...[
                              Row(
                                children: [
                                  const Icon(Icons.lightbulb_outline, color: AppColors.goldLight, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Meaning & Life Lesson',
                                    style: GoogleFonts.philosopher(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.goldLight,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildConversationalText(chapter.localizedDetailedSummary(lang)),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
