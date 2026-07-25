import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';

class DevotionalCategoryScreen extends ConsumerWidget {
  final String categoryKey;

  const DevotionalCategoryScreen({super.key, required this.categoryKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lang = ref.watch(languageProvider);
    final isTe = lang == 'te';

    // Categories metadata
    String getCategoryTitle() {
      switch (categoryKey) {
        case 'mantras':
          return isTe ? 'మంత్రాలు' : 'MANTRAS';
        case 'stotrams':
          return isTe ? 'స్తోత్రాలు' : 'STOTRAMS';

        default:
          return isTe ? 'భక్తి' : 'DEVOTIONAL';
      }
    }

    String getCategoryDescription() {
      switch (categoryKey) {
        case 'mantras':
          return isTe
              ? 'దైనందిన సాధన కొరకు పవిత్ర మంత్రాలు'
              : 'Sacred chants for daily meditation & energy';
        case 'stotrams':
          return isTe
              ? 'భక్తి ప్రపత్తులతో కూడిన స్తోత్రాలు'
              : 'Devotional hymns praising the divine virtues';

        default:
          return '';
      }
    }

    // Static list of items for each category strictly mapped
    List<(String, String, String)> getItemsList() {
      switch (categoryKey) {
        case 'mantras':
          return [
            (
              isTe ? 'గాయత్రీ మంత్రం' : 'Gayatri Mantra',
              'Gayatri Mantra',
              'mantra_003_gayatri'
            ),
            (
              isTe ? 'మహామృత్యుంజయ మంత్రం' : 'Mahamrityunjaya Mantra',
              'Mahamrityunjaya Mantra',
              'mantra_004_mahamrityunjaya'
            ),
            (
              isTe ? 'హనుమాన్ మంత్రం' : 'Hanuman Mantra',
              'Hanuman Mantra',
              'mantra_008_hanuman'
            ),
            (
              isTe ? 'మహాలక్ష్మీ మంత్రం' : 'Mahalakshmi Mantra',
              'Mahalakshmi Mantra',
              'mantra_007_lakshmi'
            ),
            (
              isTe ? 'దుర్గా మంత్రం' : 'Durga Mantra',
              'Durga Mantra',
              'mantra_010_durga'
            ),
            (
              isTe ? 'శివ పంచాక్షరి' : 'Shiva Panchakshari',
              'Shiva Panchakshari',
              'mantra_002_panchakshara'
            ),
            (
              isTe ? 'విష్ణు మంత్రం' : 'Vishnu Mantra',
              'Vishnu Mantra',
              'mantra_013_vishnu'
            ),
          ];
        case 'stotrams':
          return [
            (
              isTe ? 'లింగాష్టకం' : 'Lingashtakam',
              'Lingashtakam',
              'stotram_lingashtakam'
            ),
            (
              isTe ? 'శివ తాండవ స్తోత్రం' : 'Shiva Tandava Stotram',
              'Shiva Tandava Stotram',
              'stotram_shiva_tandava'
            ),
            (
              isTe ? 'వేంకటేశ్వర సుప్రభాతం' : 'Venkateswara Suprabhatam',
              'Venkateswara Suprabhatam',
              'stotram_venkateswara_suprabhatam'
            ),
            (
              isTe ? 'కనకధార స్తోత్రం' : 'Kanakadhara Stotram',
              'Kanakadhara Stotram',
              'stotram_kanakadhara'
            ),
            (
              isTe ? 'లక్ష్మీ అష్టకం' : 'Lakshmi Ashtakam',
              'Lakshmi Ashtakam',
              'stotram_lakshmi_ashtakam'
            ),
            (
              isTe ? 'హనుమాన్ స్తోత్రం' : 'Hanuman Stotram',
              'Hanuman Stotram',
              'stotram_hanuman_stotram'
            ),
          ];

        default:
          return [];
      }
    }

    final items = getItemsList();

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            if (context.canPop())
              context.pop();
            else
              context.go('/slokas');
          },
        ),
        centerTitle: true,
        title: Text(
          getCategoryTitle(),
          style: GoogleFonts.cinzel(
            fontSize: 18,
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
              const SizedBox(height: 8),
              Text(
                getCategoryDescription(),
                style: GoogleFonts.philosopher(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: AppColors.gold.withOpacity(0.85),
                ),
              ),
              const SizedBox(height: 16),
              Divider(
                color: AppColors.gold.withOpacity(0.3),
                thickness: 0.8,
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: ListView.builder(
                      itemCount: items.length,
                      padding: const EdgeInsets.only(top: 8, bottom: 80),
                      itemBuilder: (context, index) {
                        final (localTitle, _, id) = items[index];
                        return Column(
                          children: [
                            ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 8),
                              title: Text(
                                localTitle,
                                style: GoogleFonts.philosopher(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              trailing: const Icon(
                                Icons.chevron_right,
                                color: AppColors.gold,
                                size: 18,
                              ),
                              onTap: () {
                                context.push('/slokas/detail/$id');
                              },
                            ),
                            Divider(
                              color: AppColors.gold.withOpacity(0.2),
                              thickness: 0.6,
                              height: 1,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
