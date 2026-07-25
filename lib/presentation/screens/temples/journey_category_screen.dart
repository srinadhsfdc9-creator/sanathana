import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/temple_image_helper.dart';
import '../../../data/models/temple_model.dart';
import '../../providers/app_providers.dart';

class JourneyCategoryScreen extends ConsumerWidget {
  final String categoryKey;

  const JourneyCategoryScreen({
    super.key,
    required this.categoryKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);

    // Map Category details
    final String title;
    final String description;
    final String bannerImage;
    final AsyncValue<List<TempleModel>> templesAsync;

    switch (categoryKey) {
      case 'jyotirlinga':
        title = '12 Jyotirlingas';
        description =
            'The twelve sacred shrines where Lord Shiva manifested as a fiery column of light (Jyotirlinga).';
        bannerImage = 'assets/images/journey_jyotirlinga_new.png';
        templesAsync = ref.watch(jyotirlingasProvider);
        break;
      case 'shaktiPeetha':
        title = '51 Shakti Peethas';
        description =
            'The fifty-one sacred shrines representing the fallen body parts of Sati Devi, where Goddess Shakti is worshipped.';
        bannerImage = 'assets/images/journey_shaktipeetha_new.jpg';
        templesAsync = ref.watch(shaktiPeethasProvider);
        break;
      case 'charDham':
        title = 'Char Dham';
        description =
            'The four holy abodes of Hindu pilgrimage located in the four cardinal directions of India.';
        bannerImage = 'assets/images/journey_chardham_new.jpg';
        templesAsync = ref.watch(charDhamProvider);
        break;
      case 'pancharama':
        title = 'Pancharama Kshetras';
        description =
            'The five sacred temples of Lord Shiva situated in Andhra Pradesh, established from a single Shivling.';
        bannerImage = 'assets/images/journey_pancharama.png';
        templesAsync = ref.watch(pancharamaProvider);
        break;
      default:
        title = 'Sacred Yatras';
        description = 'Explore the holy pilgrimage trails of Sanatana Dharma.';
        bannerImage = 'assets/images/temple_default.png';
        templesAsync = const AsyncValue.data([]);
    }

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: CustomScrollView(
            slivers: [
              // Hero Banner
              SliverToBoxAdapter(
                child: _buildHero(context, bannerImage, title, description),
              ),
              // Temple List
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                sliver: templesAsync.when(
                  loading: () => const SliverFillRemaining(
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.gold),
                    ),
                  ),
                  error: (err, _) => SliverFillRemaining(
                    child: Center(
                      child: Text(
                        'Error loading temples: $err',
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                  ),
                  data: (temples) {
                    if (temples.isEmpty) {
                      return const SliverFillRemaining(
                        child: Center(
                          child: Text(
                            'No temples found in this category.',
                            style: TextStyle(color: AppColors.warmGray),
                          ),
                        ),
                      );
                    }

                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, idx) {
                          final temple = temples[idx];
                          final name = temple.localizedName(lang);
                          final location =
                              '${temple.location.city}, ${temple.location.state}';
                          final imagePath = TempleImageHelper.resolve(
                              temple.id, temple.network);

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Center(
                              child: ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 800),
                                child: GestureDetector(
                                  onTap: () =>
                                      context.push('/temples/${temple.id}'),
                                  child: Container(
                                    height: 110,
                                    decoration: BoxDecoration(
                                      color: AppColors
                                          .darkCard, // Rich Charcoal (#141414)
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                          color: AppColors.cardBorder,
                                          width: 1.2),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Row(
                                      children: [
                                        // Temple Image
                                        Container(
                                          width: 110,
                                          height: 110,
                                          child: Image.asset(
                                            imagePath,
                                            fit: BoxFit.cover,
                                            errorBuilder: (_, __, ___) =>
                                                Container(
                                              color: Colors.black26,
                                              child: const Icon(
                                                  Icons.temple_hindu,
                                                  color: AppColors.gold,
                                                  size: 24),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        // Temple Details
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12, horizontal: 8),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      name,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        color:
                                                            AppColors.goldLight,
                                                        fontSize: 14.5,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Row(
                                                      children: [
                                                        const Icon(
                                                            Icons.location_on,
                                                            color: AppColors
                                                                .accent,
                                                            size: 12),
                                                        const SizedBox(
                                                            width: 4),
                                                        Expanded(
                                                          child: Text(
                                                            location,
                                                            style: GoogleFonts
                                                                .inter(
                                                              color: Colors
                                                                  .white70,
                                                              fontSize: 11,
                                                            ),
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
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
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        childCount: temples.length,
                      ),
                    );
                  },
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 80), // Space for bottom navbar
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context, String bannerImage, String title,
      String description) {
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
              bannerImage,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.darkCard),
            ),
            Positioned.fill(
              child: DecoratedBox(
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
                      context.go('/temples');
                  },
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.cinzel(
                      color: const Color(0xFFD4AF37),
                      fontSize: isMobile ? 18 : 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      shadows: const [
                        Shadow(color: Colors.black, blurRadius: 8)
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: GoogleFonts.inter(
                      color: Colors.white.withOpacity(0.85),
                      fontSize: isMobile ? 10.5 : 12,
                      height: 1.35,
                      shadows: const [
                        Shadow(color: Colors.black, blurRadius: 6)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
