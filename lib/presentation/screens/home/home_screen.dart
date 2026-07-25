import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/panchang_details_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final PageController _bannerPageController;
  int _currentBannerPage = 0;
  Timer? _bannerTimer;

  @override
  void initState() {
    super.initState();
    _bannerPageController = PageController();
    _bannerTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_bannerPageController.hasClients) {
        final nextPage = (_currentBannerPage + 1) % 3;
        _bannerPageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerPageController.dispose();
    _bannerTimer?.cancel();
    super.dispose();
  }

  Widget _constrained(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 950),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // AMOLED Friendly Black Background
      body: SafeArea(
        top: false, // Allow Hero Banner to occupy the top area fully
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _constrained(_buildHeroCard(context)),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Content Row: Continue Reading & Daily Japa Challenge
                  _constrained(const _ContentRow()),
                  const SizedBox(height: 20),

                  // Devotional Quick Actions
                  _constrained(const _DevotionalQuickActions()),
                  const SizedBox(height: 20),

                  // Thin Gold Divider
                  _constrained(
                    Divider(
                        color: AppColors.gold.withOpacity(0.3), thickness: 0.8),
                  ),
                  const SizedBox(height: 20),

                  // Sacred Journeys Section
                  _constrained(const _SacredJourneysSection()),
                  const SizedBox(height: 24),

                  // Thin Gold Divider
                  _constrained(
                    Divider(
                        color: AppColors.gold.withOpacity(0.3), thickness: 0.8),
                  ),
                  const SizedBox(height: 20),

                  // Scriptures Section
                  _constrained(const _ScripturesSection()),
                  const SizedBox(height: 24),

                  // Thin Gold Divider
                  _constrained(
                    Divider(
                        color: AppColors.gold.withOpacity(0.3), thickness: 0.8),
                  ),
                  const SizedBox(height: 20),

                  // Bottom Row: Today's Panchangam & Daily Wisdom
                  _constrained(const _BottomRow()),
                  const SizedBox(
                      height: 100), // Spacing for bottom navigation bar
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    final banners = [
      (
        'assets/images/hero_krishna_new.jpg',
        'Discover • Learn • Live Dharma',
        'Vrindavan Dham',
        '/temples',
        Alignment.center,
      ),
      (
        'assets/images/hero_kailash_shiva.png',
        'Walk the Path of Shiva',
        'Mount Kailash',
        '/temples/jyotirlinga_kedarnath',
        Alignment.center,
      ),
      (
        'assets/images/journey_scriptures_new.jpg',
        'Dialogue on Duty & Devotion',
        'Sacred Scriptures',
        '/scriptures',
        Alignment.center,
      ),
      (
        'assets/images/hero_ram_ayodhya_new.jpg',
        'Maryada Purushottam Sri Rama',
        'Ayodhya Dham',
        '/scriptures/scripture_02_ramayana',
        Alignment.topCenter,
      ),
    ];

    final isMobile = MediaQuery.of(context).size.width < 600;
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      margin: EdgeInsets.only(
        top: topPadding, // No white header area, sits right at the top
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
            PageView.builder(
              controller: _bannerPageController,
              onPageChanged: (page) {
                setState(() {
                  _currentBannerPage = page;
                });
              },
              itemCount: banners.length,
              itemBuilder: (context, idx) {
                final (image, subtitle, title, route, alignment) = banners[idx];
                return GestureDetector(
                  onTap: () => context.go(route),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        image,
                        fit: BoxFit.cover,
                        alignment: alignment,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.darkCard,
                          child: const Center(
                            child: Icon(Icons.image_not_supported_outlined,
                                color: AppColors.gold, size: 48),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.black.withOpacity(0.65),
                                Colors.black.withOpacity(0.15),
                                Colors.black.withOpacity(0.75),
                              ],
                              stops: const [0.0, 0.5, 1.0],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Sanatana Darshan',
                              style: GoogleFonts.cinzel(
                                fontSize: isMobile ? 11 : 14,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFD4AF37),
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              title,
                              style: GoogleFonts.poppins(
                                fontSize: isMobile ? 18 : 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                shadows: const [
                                  Shadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                      offset: Offset(0, 2))
                                ],
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: GoogleFonts.inter(
                                fontSize: isMobile ? 9 : 11,
                                color: const Color(0xFFF8F6F0).withOpacity(0.8),
                                shadows: const [
                                  Shadow(
                                      color: Colors.black,
                                      blurRadius: 6,
                                      offset: Offset(0, 1))
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            // Carousel Indicators
            Positioned(
              bottom: 16,
              left: 20,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  banners.length,
                  (index) => Container(
                    width: _currentBannerPage == index ? 16 : 6,
                    height: 6,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: _currentBannerPage == index
                          ? const Color(0xFFD4AF37)
                          : const Color(0xFFD4AF37).withOpacity(0.3),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContentRow extends ConsumerWidget {
  const _ContentRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final japaState = ref.watch(japaProvider);
    final japaNotifier = ref.read(japaProvider.notifier);
    final isMobile = MediaQuery.of(context).size.width < 600;

    final continueReadingCard = GestureDetector(
      onTap: () => context.push('/scriptures/scripture_01_bhagavad_gita'),
      child: Container(
        height: 140,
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
                'assets/images/scripture_gita_new.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.4),
                      Colors.black.withOpacity(0.85),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.menu_book_outlined,
                            color: AppColors.gold, size: 15),
                        const SizedBox(width: 6),
                        Text(
                          'Continue Reading',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bhagavad Gita',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Chapter 2 • Verse 47',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: AppColors.warmGray,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Resume →',
                          style: GoogleFonts.poppins(
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                          ),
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

    final japaCard = GestureDetector(
      onTap: () => context.go('/japa'),
      child: Container(
        height: 140,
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
                'assets/images/japa_mala.png',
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
                      Colors.black.withOpacity(0.9),
                    ],
                    stops: const [0.2, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.self_improvement_outlined,
                            color: AppColors.gold, size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Daily Japa',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          japaState.mantraName,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${japaState.completedChants} / ${japaState.targetChants} Chants',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            color: AppColors.warmGray,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: japaState.targetChants > 0
                                  ? japaState.completedChants /
                                      japaState.targetChants
                                  : 0,
                              backgroundColor: Colors.white10,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.gold),
                              minHeight: 3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () => japaNotifier.incrementChant(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.gold,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '+1',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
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

    final sadhanaCard = GestureDetector(
      onTap: () => context.go('/japa'),
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.cardBorder, width: 1.2),
          color: AppColors.darkCard,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              right: -30,
              bottom: -30,
              child: Icon(
                Icons.local_fire_department,
                size: 150,
                color: AppColors.gold.withOpacity(0.05),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.stars_outlined,
                          color: AppColors.gold, size: 16),
                      const SizedBox(width: 6),
                      Text(
                        'Sadhana Streak',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.goldLight,
                        ),
                      ),
                    ],
                  ),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${japaState.streakDays}',
                          style: GoogleFonts.cinzel(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                  color: AppColors.gold.withOpacity(0.5),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2)),
                            ],
                          ),
                        ),
                        Text(
                          japaState.streakDays == 1 ? 'Day' : 'Days',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Keep going! →',
                        style: GoogleFonts.poppins(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.warmGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: continueReadingCard),
              const SizedBox(width: 12),
              Expanded(child: sadhanaCard),
            ],
          ),
          const SizedBox(height: 12),
          japaCard,
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: continueReadingCard),
        const SizedBox(width: 12),
        Expanded(child: japaCard),
        const SizedBox(width: 12),
        Expanded(child: sadhanaCard),
      ],
    );
  }
}

class _SacredJourneysSection extends ConsumerWidget {
  const _SacredJourneysSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final journeys = [
      (
        '12 Jyotirlingas',
        'Sacred Shiva Shrines',
        'jyotirlinga',
        'assets/images/journey_jyotirlinga_new.png',
      ),
      (
        '51 Shakti Peethas',
        'Divine Mother Abodes',
        'shaktiPeetha',
        'assets/images/journey_shaktipeetha_new.jpg',
      ),
      (
        'Char Dham',
        'Four Eternal Portals',
        'charDham',
        'assets/images/journey_chardham_new.jpg',
      ),
      (
        'Pancharama Kshetras',
        'Five Sacred Shiva Temples',
        'pancharama',
        'assets/images/journey_pancharama.png',
      ),
    ];

    final isMobile = MediaQuery.of(context).size.width < 750;

    Widget buildCard(BuildContext context, String title, String subtitle,
        String key, String image,
        {double? width}) {
      return GestureDetector(
        onTap: () => context.push('/temples/category/$key'),
        child: Container(
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                image,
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
                      Colors.black.withOpacity(0.88)
                    ],
                    stops: const [0.3, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 8,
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
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.explore_outlined, color: AppColors.gold, size: 18),
            const SizedBox(width: 8),
            Text(
              'Sacred Journeys',
              style: GoogleFonts.cinzel(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.goldLight,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: isMobile
              ? ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: journeys.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final (title, subtitle, key, image) = journeys[index];
                    return buildCard(context, title, subtitle, key, image,
                        width: 130);
                  },
                )
              : Row(
                  children: [
                    Expanded(
                        child: buildCard(context, journeys[0].$1,
                            journeys[0].$2, journeys[0].$3, journeys[0].$4)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: buildCard(context, journeys[1].$1,
                            journeys[1].$2, journeys[1].$3, journeys[1].$4)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: buildCard(context, journeys[2].$1,
                            journeys[2].$2, journeys[2].$3, journeys[2].$4)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: buildCard(context, journeys[3].$1,
                            journeys[3].$2, journeys[3].$3, journeys[3].$4)),
                  ],
                ),
        ),
      ],
    );
  }
}

class _ScripturesSection extends StatelessWidget {
  const _ScripturesSection();

  @override
  Widget build(BuildContext context) {
    final scriptures = [
      (
        'Bhagavad Gita',
        'Dialogue on Duty & Devotion',
        'scripture_01_bhagavad_gita',
        'assets/images/scripture_gita.png',
      ),
      (
        'Ramayana',
        'Epic of ideal dharma & conduct',
        'scripture_02_ramayana',
        'assets/images/scripture_ramayana.png',
      ),
      (
        'Mahabharata',
        'The longest epic of humanity',
        'scripture_03_mahabharata',
        'assets/images/scripture_mahabharata.png',
      ),
    ];

    final isMobile = MediaQuery.of(context).size.width < 750;

    Widget buildCard(BuildContext context, String title, String subtitle,
        String key, String image,
        {double? width}) {
      return GestureDetector(
        onTap: () => context.push('/scriptures/$key'),
        child: Container(
          width: width,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                image,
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
                      Colors.black.withOpacity(0.88)
                    ],
                    stops: const [0.3, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 8,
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
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.book_outlined, color: AppColors.gold, size: 18),
            const SizedBox(width: 8),
            Text(
              'Scriptures',
              style: GoogleFonts.cinzel(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.goldLight,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: isMobile
              ? ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: scriptures.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final (title, subtitle, key, image) = scriptures[index];
                    return buildCard(context, title, subtitle, key, image,
                        width: 130);
                  },
                )
              : Row(
                  children: [
                    Expanded(
                        child: buildCard(
                            context,
                            scriptures[0].$1,
                            scriptures[0].$2,
                            scriptures[0].$3,
                            scriptures[0].$4)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: buildCard(
                            context,
                            scriptures[1].$1,
                            scriptures[1].$2,
                            scriptures[1].$3,
                            scriptures[1].$4)),
                    const SizedBox(width: 10),
                    Expanded(
                        child: buildCard(
                            context,
                            scriptures[2].$1,
                            scriptures[2].$2,
                            scriptures[2].$3,
                            scriptures[2].$4)),
                  ],
                ),
        ),
      ],
    );
  }
}

class _BottomRow extends ConsumerWidget {
  const _BottomRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final panchangAsync = ref.watch(todayPanchangProvider);
    final wisdomAsync = ref.watch(dailyGitaWisdomProvider);
    final lang = ref.watch(languageProvider);
    final isMobile = MediaQuery.of(context).size.width < 600;

    final panchangCard = GestureDetector(
      onTap: () => PanchangDetailsSheet.show(context),
      child: Container(
        height: 160,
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
                'assets/images/hero_tirumala_dawn.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (_, __, ___) => Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF0D1B2A), Color(0xFF1A3A4A)],
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.9),
                    ],
                    stops: const [0.2, 1.0],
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
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            color: AppColors.gold, size: 13),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            "Panchangam",
                            style: GoogleFonts.poppins(
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.goldLight,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    panchangAsync.when(
                      loading: () => const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.gold, strokeWidth: 1.5)),
                      error: (_, __) =>
                          _buildPanchangLines('6:00 AM', '6:53 PM', 'Dashami'),
                      data: (p) => _buildPanchangLines(
                        (p?.sunrise.isNotEmpty == true)
                            ? p!.sunrise
                            : '6:00 AM',
                        (p?.sunset.isNotEmpty == true) ? p!.sunset : '6:53 PM',
                        (p?.tithiName.isNotEmpty == true)
                            ? p!.tithiName
                            : 'Dashami',
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Details →',
                          style: GoogleFonts.poppins(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                          ),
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

    final wisdomCard = Container(
      height: 160,
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder, width: 1.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19.0),
        child: Row(
          children: [
            // 70% width for the quote content on a solid black background
            Expanded(
              flex: 7,
              child: Container(
                color: Colors.black, // Pure black background for readability
                padding: const EdgeInsets.all(12),
                child: wisdomAsync.when(
                  loading: () => const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.gold, strokeWidth: 1.5)),
                  error: (_, __) => _buildWisdomContent(
                      context,
                      ref,
                      'Chapter 2 • Verse 47',
                      'Perform your duty without expectation.'),
                  data: (wisdom) => _buildWisdomContent(
                    context,
                    ref,
                    wisdom?.source ?? 'Chapter 2 • Verse 47',
                    wisdom?.getLocalizedTranslation(lang) ??
                        'Perform your duty without expectation.',
                    slokaId: wisdom?.slokaId,
                  ),
                ),
              ),
            ),
            // 30% width for the background image
            Expanded(
              flex: 3,
              child: Image.asset(
                'assets/images/gita_wisdom.png',
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(
        children: [
          panchangCard,
          const SizedBox(height: 12),
          wisdomCard,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: panchangCard),
        const SizedBox(width: 12),
        Expanded(child: wisdomCard),
      ],
    );
  }

  Widget _buildPanchangLines(String sunrise, String sunset, String tithi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _panchangRow(Icons.wb_sunny_outlined, sunrise),
        const SizedBox(height: 5),
        _panchangRow(Icons.wb_twilight_outlined, sunset),
        const SizedBox(height: 5),
        _panchangRow(Icons.brightness_3_outlined, tithi),
      ],
    );
  }

  Widget _panchangRow(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.gold.withOpacity(0.7), size: 12),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildWisdomContent(
      BuildContext context, WidgetRef ref, String source, String quote,
      {String? slokaId}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.lightbulb_outline,
                color: AppColors.gold, size: 13),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                "Daily Wisdom",
                style: GoogleFonts.poppins(
                  fontSize: 10.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldLight,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Text(
              quote,
              style: GoogleFonts.inter(
                color: AppColors.textOnDark,
                fontSize: 9.5,
                fontStyle: FontStyle.italic,
                height: 1.25,
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                source,
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            GestureDetector(
              onTap: () {
                if (slokaId != null) {
                  if (slokaId.startsWith('mantra_')) {
                    context.push('/slokas/mantra/$slokaId');
                  } else {
                    context.push('/slokas/detail/$slokaId');
                  }
                } else {
                  context.go('/slokas');
                }
              },
              child: Text(
                'Read →',
                style: GoogleFonts.poppins(
                  fontSize: 9.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.gold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DevotionalQuickActions extends StatelessWidget {
  const _DevotionalQuickActions();

  @override
  Widget build(BuildContext context) {
    final actions = [
      (
        'Mantras',
        'Sacred Chants',
        Icons.self_improvement,
        'assets/images/hero_krishna_new.jpg',
        '/slokas/category/mantras'
      ),
      (
        'Stotrams',
        'Devotional Hymns',
        Icons.local_florist_outlined,
        'assets/images/hero_kailash_shiva.png',
        '/slokas/category/stotrams'
      ),

    ];

    final isMobile = MediaQuery.of(context).size.width < 750;

    final cards = actions.map((action) {
      final (title, subtitle, icon, image, route) = action;
      return Expanded(
        child: GestureDetector(
          onTap: () => context.go(route),
          child: Container(
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.cardBorder, width: 1.2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15.0),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    image,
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
                          Colors.black.withOpacity(0.85)
                        ],
                        stops: const [0.3, 1.0],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(icon, color: AppColors.gold, size: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: GoogleFonts.inter(
                                color: AppColors.textSecondary,
                                fontSize: 8.5,
                              ),
                              maxLines: 1,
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
        ),
      );
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.self_improvement, color: AppColors.gold, size: 18),
            const SizedBox(width: 8),
            Text(
              'Devotional',
              style: GoogleFonts.cinzel(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.goldLight,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            cards[0],
            const SizedBox(width: 10),
            cards[1],
          ],
        ),
      ],
    );
  }
}
