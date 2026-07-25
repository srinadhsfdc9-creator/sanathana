import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';
import '../../../core/utils/temple_image_helper.dart';
import '../../../core/utils/sloka_image_helper.dart';
import '../../providers/app_providers.dart';
import '../../widgets/animations/premium_animations.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';
  final _recentSearches = <String>['Somnath', 'Mahamrityunjaya', 'Tirupati'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(languageProvider);
    final isDark = ref.watch(themeModeProvider);

    return DecoratedBox(
      decoration: isDark
          ? AppDecorations.darkPageBackground
          : AppDecorations.pageBackground,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor:
              isDark ? AppColors.textOnDark : AppColors.textPrimary,
          title: Container(
            height: 42,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkCard.withOpacity(0.65)
                  : AppColors.creamSurface.withOpacity(0.85),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark
                    ? AppColors.gold.withOpacity(0.3)
                    : AppColors.cardBorder,
                width: 1.2,
              ),
              boxShadow: isDark
                  ? [
                      BoxShadow(
                        color: AppColors.gold.withOpacity(0.04),
                        blurRadius: 8,
                        spreadRadius: 1,
                      )
                    ]
                  : null,
            ),
            child: TextField(
              controller: _controller,
              autofocus: true,
              style: TextStyle(
                color: isDark ? AppColors.textOnDark : AppColors.textPrimary,
                fontSize: 14,
              ),
              decoration: InputDecoration(
                hintText: 'Search temples, slokas...',
                hintStyle:
                    const TextStyle(color: AppColors.warmGray, fontSize: 14),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.primary, size: 20),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear,
                            size: 18, color: AppColors.warmGray),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
              onChanged: (v) => setState(() => _query = v),
              onSubmitted: (v) {
                if (v.isNotEmpty && !_recentSearches.contains(v)) {
                  setState(() => _recentSearches.insert(0, v));
                }
              },
            ),
          ),
        ),
        body: _query.isEmpty
            ? _EmptySearchState(
                recentSearches: _recentSearches,
                isDark: isDark,
                onTap: (s) {
                  _controller.text = s;
                  setState(() => _query = s);
                },
                onClearRecent: () => setState(() => _recentSearches.clear()),
              )
            : _SearchResults(query: _query, lang: lang, isDark: isDark),
      ),
    );
  }
}

// ── Empty State ────────────────────────────────────────────────────────────────
class _EmptySearchState extends StatelessWidget {
  final List<String> recentSearches;
  final bool isDark;
  final ValueChanged<String> onTap;
  final VoidCallback onClearRecent;

  const _EmptySearchState({
    required this.recentSearches,
    required this.isDark,
    required this.onTap,
    required this.onClearRecent,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? AppColors.textOnDark : AppColors.textPrimary;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent Searches
          if (recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Searches',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Philosopher',
                    fontSize: 15,
                    color: AppColors.primary,
                  ),
                ),
                TextButton(
                  onPressed: onClearRecent,
                  child: const Text('Clear',
                      style:
                          TextStyle(color: AppColors.warmGray, fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...recentSearches.map(
              (s) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkCard.withOpacity(0.55)
                      : AppColors.creamSurface.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isDark
                        ? AppColors.gold.withOpacity(0.2)
                        : AppColors.cardBorder,
                    width: 1,
                  ),
                ),
                child: ListTile(
                  dense: true,
                  leading: const Icon(Icons.history,
                      color: AppColors.warmGray, size: 18),
                  title: Text(s,
                      style: TextStyle(
                        fontSize: 13,
                        color: textColor,
                      )),
                  trailing: const Icon(Icons.north_west,
                      size: 14, color: AppColors.warmGray),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  onTap: () => onTap(s),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Trending Chips
          const Text(
            'Trending',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Philosopher',
              fontSize: 15,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              'Jyotirlinga',
              'Shakti Peetha',
              'Gayatri Mantra',
              'Tirupati',
              'Mahamrityunjaya',
              'Char Dham',
              'Hanuman Chalisa',
            ]
                .map((t) => GestureDetector(
                      onTap: () => onTap(t),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkCard.withOpacity(0.55)
                              : AppColors.creamSurface.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark
                                ? AppColors.gold.withOpacity(0.25)
                                : AppColors.cardBorder,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.trending_up,
                                size: 13,
                                color: isDark
                                    ? AppColors.gold
                                    : AppColors.primary),
                            const SizedBox(width: 5),
                            Text(t,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: textColor,
                                )),
                          ],
                        ),
                      ),
                    ))
                .toList(),
          ),

          const SizedBox(height: 32),

          // Quick Category Row
          const Text(
            'Browse By Category',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Philosopher',
              fontSize: 15,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 14),
          _CategoryRow(isDark: isDark, onTap: onTap),
        ],
      ),
    );
  }
}

class _CategoryRow extends StatelessWidget {
  final bool isDark;
  final ValueChanged<String> onTap;
  const _CategoryRow({required this.isDark, required this.onTap});

  static const _categories = [
    ('Shiva', 'shiva', 'assets/images/festival_shivaratri.png'),
    ('Vishnu', 'vishnu', 'assets/images/festival_holi.png'),
    ('Devi', 'devi', 'assets/images/festival_navratri.png'),
    ('Ganesh', 'ganesh', 'assets/images/festival_ganesh.png'),
    ('Kedarnath', 'kedarnath', 'assets/images/temple_kedarnath.png'),
    ('Somnath', 'somnath', 'assets/images/somnath.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) {
          final (label, query, asset) = _categories[i];
          return GestureDetector(
            onTap: () => onTap(query),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? AppColors.gold.withOpacity(0.35)
                          : AppColors.cardBorder,
                      width: 1.5,
                    ),
                    boxShadow: isDark
                        ? [
                            BoxShadow(
                              color: AppColors.gold.withOpacity(0.12),
                              blurRadius: 8,
                              spreadRadius: 1,
                            )
                          ]
                        : null,
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(asset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.temple_hindu,
                          color: AppColors.primary)),
                ),
                const SizedBox(height: 6),
                Text(label,
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.warmGray,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Search Results ─────────────────────────────────────────────────────────────
class _SearchResults extends ConsumerWidget {
  final String query;
  final String lang;
  final bool isDark;

  const _SearchResults(
      {required this.query, required this.lang, required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templesAsync = ref.watch(searchTemplesProvider(query));
    final slokasAsync = ref.watch(searchSlokasProvider(query));
    final textColor = isDark ? AppColors.textOnDark : AppColors.textPrimary;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Temples Section ─────────────────────────────────────
          templesAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
            ),
            error: (_, __) => const SizedBox.shrink(),
            data: (temples) {
              if (temples.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Row(
                      children: [
                        const Icon(Icons.temple_hindu,
                            color: AppColors.primary, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Temples  (${temples.length})',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            fontFamily: 'Philosopher',
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 204,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: temples.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 14),
                      itemBuilder: (_, i) {
                        final t = temples[i];
                        final asset =
                            TempleImageHelper.resolve(t.id, t.network);
                        return TiltCardWrapper(
                          child: GestureDetector(
                            onTap: () => context.push('/temples/${t.id}'),
                            child: Container(
                              width: 155,
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.darkCard.withOpacity(0.65)
                                    : AppColors.creamSurface.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.gold.withOpacity(0.25)
                                      : AppColors.cardBorder,
                                  width: 1.2,
                                ),
                                boxShadow: isDark
                                    ? [
                                        BoxShadow(
                                          color:
                                              AppColors.gold.withOpacity(0.04),
                                          blurRadius: 8,
                                        )
                                      ]
                                    : null,
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                children: [
                                  // Image
                                  Expanded(
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        Image.asset(asset,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Container(
                                                  color: AppColors.darkElevated,
                                                  child: const Icon(
                                                      Icons.temple_hindu,
                                                      color: AppColors.primary,
                                                      size: 32),
                                                )),
                                        Positioned.fill(
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.transparent,
                                                  Colors.black.withOpacity(0.65)
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 6,
                                          left: 8,
                                          right: 8,
                                          child: Text(
                                            t.localizedName(lang),
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: 'Philosopher',
                                              color: AppColors.textOnDark,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Location
                                  Padding(
                                    padding:
                                        const EdgeInsets.fromLTRB(8, 8, 8, 8),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.location_on,
                                            color: AppColors.accent, size: 10),
                                        const SizedBox(width: 3),
                                        Expanded(
                                          child: Text(
                                            '${t.location.city}, ${t.location.state}',
                                            style: const TextStyle(
                                              fontSize: 9,
                                              color: AppColors.warmGray,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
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
              );
            },
          ),

          // ── Slokas Section ──────────────────────────────────────
          slokasAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                  child: CircularProgressIndicator(color: AppColors.primary)),
            ),
            error: (_, __) => const SizedBox.shrink(),
            data: (slokas) {
              if (slokas.isEmpty) return const SizedBox.shrink();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
                    child: Row(
                      children: [
                        const Icon(Icons.menu_book,
                            color: AppColors.primary, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Slokas  (${slokas.length})',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            fontFamily: 'Philosopher',
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ...slokas.map((s) {
                    final asset = SlokaImageHelper.resolve(s.deityCategory);
                    return TiltCardWrapper(
                      child: GestureDetector(
                        onTap: () => s.type == 'mantra'
                            ? context.push('/slokas/mantra/${s.id}')
                            : context.push('/slokas/detail/${s.id}'),
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                          height: 72,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard.withOpacity(0.65)
                                : AppColors.creamSurface.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.gold.withOpacity(0.25)
                                  : AppColors.cardBorder,
                              width: 1.2,
                            ),
                            boxShadow: isDark
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    )
                                  ]
                                : null,
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Row(
                            children: [
                              // Deity thumbnail
                              SizedBox(
                                width: 72,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(asset,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                              color: AppColors.darkElevated,
                                              child: const Icon(
                                                  Icons.self_improvement,
                                                  color: AppColors.primary,
                                                  size: 24),
                                            )),
                                    Positioned.fill(
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                            colors: [
                                              Colors.transparent,
                                              (isDark
                                                      ? AppColors.darkCard
                                                      : AppColors.creamSurface)
                                                  .withOpacity(0.5)
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Info
                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(10, 8, 10, 8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        s.localizedTitle(lang),
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Philosopher',
                                          color: textColor,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 3),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary
                                                  .withOpacity(0.12),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              s.type.toUpperCase(),
                                              style: const TextStyle(
                                                  fontSize: 8,
                                                  color: AppColors.primary,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          if (s.source.isNotEmpty)
                                            Expanded(
                                              child: Text(
                                                s.source,
                                                style: const TextStyle(
                                                    fontSize: 10,
                                                    color: AppColors.warmGray,
                                                    fontStyle:
                                                        FontStyle.italic),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(right: 10),
                                child: Icon(Icons.arrow_forward_ios,
                                    size: 12, color: AppColors.warmGray),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              );
            },
          ),

          // No results state
          Builder(builder: (_) {
            final templesEmpty = templesAsync.valueOrNull?.isEmpty ?? true;
            final slokasEmpty = slokasAsync.valueOrNull?.isEmpty ?? true;
            if (templesEmpty &&
                slokasEmpty &&
                !templesAsync.isLoading &&
                !slokasAsync.isLoading) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 60),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.search_off,
                          color: AppColors.warmGray, size: 56),
                      const SizedBox(height: 14),
                      Text('No results for "$query"',
                          style: const TextStyle(
                              color: AppColors.warmGray, fontSize: 14)),
                      const SizedBox(height: 6),
                      const Text('Try a different search term',
                          style: TextStyle(
                              color: AppColors.warmGray, fontSize: 11)),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
