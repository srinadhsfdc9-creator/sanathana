import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../providers/app_providers.dart';
import '../../widgets/om_divider.dart';

class ChangeMantraScreen extends ConsumerStatefulWidget {
  const ChangeMantraScreen({super.key});

  @override
  ConsumerState<ChangeMantraScreen> createState() => _ChangeMantraScreenState();
}

class _ChangeMantraScreenState extends ConsumerState<ChangeMantraScreen> {
  final _customMantraController = TextEditingController();
  final _customGoalController = TextEditingController(text: '108');
  final _formKey = GlobalKey<FormState>();

  final List<String> _standardMantras = [
    'Om Namah Shivaya',
    'Om Namo Narayanaya',
    'Hare Krishna Maha Mantra',
    'Sri Rama Jaya Rama',
    'Jai Hanuman',
    'Gayatri Mantra',
    'Maha Mrityunjaya Mantra',
  ];

  @override
  void dispose() {
    _customMantraController.dispose();
    _customGoalController.dispose();
    super.dispose();
  }

  void _confirmMantraChange(
      BuildContext context, String mantra, int goal, bool isTe) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.cardBorder, width: 1.2),
        ),
        title: Text(
          isTe ? 'మంత్ర సాధన మార్చండి' : 'Change Challenge?',
          style: GoogleFonts.philosopher(
              color: AppColors.goldLight, fontWeight: FontWeight.bold),
        ),
        content: Text(
          isTe
              ? 'మంత్రాన్ని మార్చడం వల్ల ఈ రోజు జరిపిన జపాల సంఖ్య 0 కి రీసెట్ అవుతుంది. కొనసాగించాలా?'
              : 'Changing your mantra challenge will reset today\'s chant progress to 0. Do you want to proceed?',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(isTe ? 'రద్దు' : 'CANCEL',
                style: const TextStyle(color: AppColors.warmGray)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              ref.read(japaProvider.notifier).changeMantra(mantra, goal);
              Navigator.pop(dialogContext); // close dialog
              if (context.mounted) {
                context.go('/japa'); // go back to Japa screen
              }
            },
            child: Text(isTe ? 'అవును' : 'PROCEED'),
          ),
        ],
      ),
    );
  }

  Widget _constrained(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(languageProvider);
    const isTe = false;
    final currentMantra = ref.watch(japaProvider).mantraName;

    return Scaffold(
      backgroundColor: Colors.black, // Pure AMOLED Black Background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () => context.go('/japa'),
        ),
        title: Text(
          isTe ? 'మంత్రాన్ని ఎంచుకోండి' : 'SELECT MANTRA',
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _constrained(
                  Text(
                    isTe
                        ? 'ఆధ్యాత్మిక సాధన కోసం మీ మంత్రాన్ని మార్చుకోండి'
                        : 'Choose a mantra to start your daily spiritual chanting challenge',
                    style: GoogleFonts.philosopher(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: AppColors.warmGray,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                _constrained(const OmDivider()),
                const SizedBox(height: 20),

                // ── STANDARD MANTRAS ──────────────────────────────────
                _constrained(
                  Text(
                    isTe ? 'వైదిక మంత్రాలు' : 'Standard Mantras',
                    style: GoogleFonts.cinzel(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.gold,
                      letterSpacing: 1.0,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                _constrained(
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _standardMantras.length,
                    separatorBuilder: (_, __) => Divider(
                      color: AppColors.gold.withOpacity(0.15),
                      thickness: 0.8,
                      height: 1,
                    ),
                    itemBuilder: (context, index) {
                      final mantra = _standardMantras[index];
                      final isSelected =
                          mantra.toLowerCase() == currentMantra.toLowerCase();

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4),
                        title: Text(
                          mantra,
                          style: GoogleFonts.philosopher(
                            color:
                                isSelected ? AppColors.goldLight : Colors.white,
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                        trailing: isSelected
                            ? const Icon(Icons.check_circle,
                                color: AppColors.gold, size: 20)
                            : const Icon(Icons.chevron_right,
                                color: AppColors.gold, size: 16),
                        onTap: () {
                          if (isSelected) {
                            context.go('/japa');
                          } else {
                            _confirmMantraChange(context, mantra, 108, isTe);
                          }
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),
                _constrained(const OmDivider()),
                const SizedBox(height: 20),

                // ── CUSTOM MANTRA SECTION ─────────────────────────────
                _constrained(
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.darkSurface,
                      borderRadius: BorderRadius.circular(20),
                      border:
                          Border.all(color: AppColors.cardBorder, width: 1.2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isTe
                              ? 'కస్టమ్ మంత్రాన్ని సృష్టించండి'
                              : 'Create Custom Mantra',
                          style: GoogleFonts.philosopher(
                            color: AppColors.goldLight,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _customMantraController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: isTe
                                ? 'మంత్రం టైప్ చేయండి'
                                : 'Enter Mantra Text',
                            labelStyle: const TextStyle(
                                color: AppColors.warmGray, fontSize: 13),
                            enabledBorder: const OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.cardBorder),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.gold),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return isTe
                                  ? 'దయచేసి మంత్రాన్ని నమోదు చేయండి'
                                  : 'Please enter mantra text';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _customGoalController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: isTe
                                ? 'దైనందిన లక్ష్యం (జపాలు)'
                                : 'Daily Goal (Chants)',
                            labelStyle: const TextStyle(
                                color: AppColors.warmGray, fontSize: 13),
                            enabledBorder: const OutlineInputBorder(
                              borderSide:
                                  BorderSide(color: AppColors.cardBorder),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: AppColors.gold),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return isTe
                                  ? 'లక్ష్యాన్ని నమోదు చేయండి'
                                  : 'Please enter a goal';
                            }
                            final goal = int.tryParse(value);
                            if (goal == null || goal <= 0) {
                              return isTe
                                  ? 'ధృవీకృత సంఖ్యను నమోదు చేయండి'
                                  : 'Please enter a valid count';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.gold,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                final customMantra =
                                    _customMantraController.text.trim();
                                final customGoal = int.parse(
                                    _customGoalController.text.trim());
                                _confirmMantraChange(
                                    context, customMantra, customGoal, isTe);
                              }
                            },
                            child: Text(
                              isTe ? 'సాధన ప్రారంభించండి' : 'START CHALLENGE',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
