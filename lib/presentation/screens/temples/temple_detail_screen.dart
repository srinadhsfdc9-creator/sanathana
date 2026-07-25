import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/temple_image_helper.dart';
import '../../../data/models/temple_model.dart';
import '../../providers/app_providers.dart';

final _templeDetailProvider =
    FutureProvider.family<TempleModel?, String>((ref, id) async {
  final repo = ref.read(templeRepositoryProvider);
  return repo.getTempleById(id);
});

class TempleDetailScreen extends ConsumerWidget {
  final String templeId;
  const TempleDetailScreen({super.key, required this.templeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templeAsync = ref.watch(_templeDetailProvider(templeId));
    final lang = ref.watch(languageProvider);

    return templeAsync.when(
      loading: () => const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: AppColors.gold)),
      ),
      error: (e, _) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
            backgroundColor: Colors.black,
            leading: const BackButton(color: Colors.white)),
        body: Center(
            child: Text('Error: $e',
                style: const TextStyle(color: Colors.redAccent))),
      ),
      data: (temple) {
        if (temple == null) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
                backgroundColor: Colors.black,
                leading: const BackButton(color: Colors.white)),
            body: const Center(
                child: Text('Temple not found',
                    style: TextStyle(color: AppColors.warmGray))),
          );
        }
        return _TempleDetailContent(temple: temple, lang: lang);
      },
    );
  }
}

class _TempleDetailContent extends ConsumerWidget {
  final TempleModel temple;
  final String lang;

  const _TempleDetailContent({required this.temple, required this.lang});

  Widget _buildSliverAppBar(
      BuildContext context, String heroImage, bool isFavorited, WidgetRef ref) {
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.width < 600 ? 250 : 400,
      pinned: true,
      backgroundColor: Colors.black,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/temples');
            }
          },
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              isFavorited ? Icons.favorite : Icons.favorite_border,
              color: isFavorited ? AppColors.gold : Colors.white,
            ),
            onPressed: () {
              ref.read(favouriteTemplesProvider.notifier).toggle(temple.id);
            },
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Stack(
          fit: StackFit.expand,
          children: [
            heroImage.startsWith('assets/')
                ? Image.asset(
                    heroImage,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.darkCard),
                  )
                : Image.network(
                    heroImage,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.darkCard),
                  ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.95),
                  ],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heroImage = temple.primaryImageUrl ??
        TempleImageHelper.resolve(temple.id, temple.network);
    final favTemples = ref.watch(favouriteTemplesProvider);
    final isFavorited = favTemples.contains(temple.id);

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: CustomScrollView(
            slivers: [
              // Parallax Hero Banner
              _buildSliverAppBar(context, heroImage, isFavorited, ref),
              // Scrollable Reading Content
              SliverPadding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Temple Name
                    Text(
                      temple.localizedName(lang),
                      style: GoogleFonts.cinzel(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.goldLight,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // Location Row
                    Row(
                      children: [
                        const Icon(Icons.location_on,
                            color: AppColors.accent, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '${temple.location.city}, ${temple.location.state}',
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Quick Info Chips
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildChip(
                          temple.network == 'jyotirlinga'
                              ? 'Jyotirlinga'
                              : (temple.network == 'shaktiPeetha' ||
                                      temple.network == 'shakti_peetha')
                                  ? 'Shakti Peetha'
                                  : (temple.network == 'charDham' ||
                                          temple.network == 'char_dham')
                                      ? 'Char Dham'
                                      : temple.network == 'pancharama'
                                          ? 'Pancharama'
                                          : 'Sacred Temple',
                          Icons.temple_hindu,
                        ),
                        _buildChip(temple.location.state, Icons.map),
                        _buildChip(temple.deity, Icons.self_improvement),
                      ],
                    ),
                    if (temple.shaktiPeetha != null)
                      _buildShaktiPeethaCard(temple.shaktiPeetha!),
                    _buildDivider(),

                    // Overview
                    _buildSectionHeader('Overview'),
                    const SizedBox(height: 8),
                    _buildSectionBody(temple.localizedDescription(lang)),
                    _buildDivider(),

                    // History
                    _buildSectionHeader('History'),
                    const SizedBox(height: 8),
                    _buildSectionBody(
                      temple.history[lang] ??
                          temple.history['en'] ??
                          'Historical details are being updated.',
                    ),
                    _buildDivider(),

                    // Spiritual Significance
                    _buildSectionHeader('Spiritual Significance'),
                    const SizedBox(height: 8),
                    _buildSectionBody(
                      temple.significance[lang] ??
                          temple.significance['en'] ??
                          'Spiritual significance details are being updated.',
                    ),
                    _buildDivider(),

                    // Timings & Best Time to Visit (Side-by-side Row)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionHeader('Temple Timings'),
                              const SizedBox(height: 8),
                              _buildSectionBody(_getTimingsText(temple)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionHeader('Best Time to Visit'),
                              const SizedBox(height: 8),
                              _buildSectionBody(
                                temple.bestSeason.isNotEmpty
                                    ? temple.bestSeason
                                    : 'October to March is recommended.',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    _buildDivider(),

                    // How to Reach
                    _buildSectionHeader('How to Reach'),
                    const SizedBox(height: 8),
                    _buildReachSection(temple.howToReach),
                    _buildDivider(),

                    // Visitor Rules
                    _buildSectionHeader('Dress Code & Entry Fee'),
                    const SizedBox(height: 8),
                    _buildRulesSection(temple),
                    _buildDivider(),

                    // Prasadam
                    _buildSectionHeader('Prasadam'),
                    const SizedBox(height: 8),
                    _buildSectionBody(
                      temple.prasad.isNotEmpty
                          ? temple.prasad
                          : 'Panchamrit, dry fruits, and sacred leaves.',
                    ),
                    _buildDivider(),

                    // Festivals
                    _buildSectionHeader('Festivals'),
                    const SizedBox(height: 8),
                    _buildSectionBody(_getFestivalsText(temple)),
                    const SizedBox(height: 120), // Spacing for bottom navbar
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder, width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.gold, size: 12),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Divider(
        color: AppColors.gold.withOpacity(0.3),
        thickness: 0.8,
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.cinzel(
        color: AppColors.goldLight,
        fontSize: 16,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildSectionBody(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        color: Colors.white.withOpacity(0.9),
        fontSize: 13.5,
        height: 1.5,
      ),
    );
  }

  String _getTimingsText(TempleModel t) {
    final morning = t.morningTimings != null
        ? 'Morning: ${t.morningTimings!.open} AM – ${t.morningTimings!.close} PM\n'
        : 'Morning: 06:00 AM – 12:00 PM\n';
    final evening = t.eveningTimings != null
        ? 'Evening: ${t.eveningTimings!.open} PM – ${t.eveningTimings!.close} PM'
        : 'Evening: 05:00 PM – 09:00 PM';
    return '$morning$evening';
  }

  String _getFestivalsText(TempleModel t) {
    if (t.specialDays != null && t.specialDays!.isNotEmpty) {
      return t.specialDays!;
    }
    final category = t.deityCategory.toLowerCase();
    if (category.contains('shiva')) {
      return 'Mahashivaratri, Kartik Purnima, Pradosha Vratam, and Shravan Month festivals.';
    } else if (category.contains('devi') || category.contains('shakti')) {
      return 'Sharad Navratri, Chaitra Navratri, Maha Durga Puja, and Vasant Panchami.';
    } else if (category.contains('vishnu')) {
      return 'Krishna Janmashtami, Rama Navami, Vaikuntha Ekadashi, and Diwali.';
    } else {
      return 'Mahashivaratri, Ganesh Chaturthi, Hanuman Jayanti, and other major solar and lunar festivals.';
    }
  }

  Widget _buildReachSection(HowToReach? reach) {
    if (reach == null) {
      return _buildSectionBody(
          'Details on transport routes are being compiled.');
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (reach.byRoad.isNotEmpty) ...[
          _reachItem(Icons.directions_car, 'By Road', reach.byRoad),
          const SizedBox(height: 8),
        ],
        if (reach.byTrain.isNotEmpty) ...[
          _reachItem(Icons.train, 'By Train', reach.byTrain),
          const SizedBox(height: 8),
        ],
        if (reach.byAir.isNotEmpty) ...[
          _reachItem(Icons.flight, 'By Air', reach.byAir),
        ],
      ],
    );
  }

  Widget _reachItem(IconData icon, String type, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.gold, size: 14),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: GoogleFonts.poppins(
                    color: AppColors.goldLight,
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 2),
              Text(
                text,
                style: GoogleFonts.inter(
                    color: Colors.white70, fontSize: 12.5, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRulesSection(TempleModel t) {
    final dress = t.dressCode.isNotEmpty
        ? t.dressCode
        : 'Traditional attire is preferred.';
    final fee = t.entryFee.isNotEmpty ? t.entryFee : 'Free Entry';
    final photo = t.photoAllowed
        ? 'Photography allowed'
        : 'Photography not allowed inside temple sanctum';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _ruleItem(Icons.checkroom, 'Dress Code', dress),
        const SizedBox(height: 8),
        _ruleItem(Icons.payments, 'Entry Fee', fee),
        const SizedBox(height: 8),
        _ruleItem(Icons.camera_alt, 'Photography', photo),
      ],
    );
  }

  Widget _ruleItem(IconData icon, String title, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.gold, size: 14),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.inter(color: Colors.white, fontSize: 12.5),
              children: [
                TextSpan(
                  text: '$title: ',
                  style: GoogleFonts.poppins(
                      color: AppColors.goldLight,
                      fontWeight: FontWeight.bold,
                      fontSize: 11.5),
                ),
                TextSpan(text: text),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildShaktiPeethaCard(ShaktiPeethaInfo info) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: AppColors.accent.withOpacity(0.3), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shield, color: AppColors.accent, size: 18),
              const SizedBox(width: 8),
              Text(
                'Shakti Peetha Details',
                style: GoogleFonts.philosopher(
                  color: AppColors.goldLight,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _peethaDetailItem('Divine Goddess', info.goddessName),
          const SizedBox(height: 8),
          _peethaDetailItem('Associated Bhairava', info.bhairavanName),
          const SizedBox(height: 8),
          _peethaDetailItem('Sati Devi Body Part', info.satiBodyPart),
        ],
      ),
    );
  }

  Widget _peethaDetailItem(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: AppColors.warmGray,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Text(': ', style: TextStyle(color: Colors.white70)),
        Expanded(
          flex: 3,
          child: Text(
            value,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
