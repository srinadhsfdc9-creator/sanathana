import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../../presentation/providers/app_providers.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/temples/temple_list_screen.dart';
import '../../presentation/screens/temples/temple_detail_screen.dart';
import '../../presentation/screens/temples/journey_category_screen.dart';
import '../../presentation/screens/temples/temple_map_screen.dart';
import '../../presentation/screens/slokas/sloka_list_screen.dart';
import '../../presentation/screens/slokas/sloka_detail_screen.dart';
import '../../presentation/screens/slokas/devotional_category_screen.dart';
import '../../presentation/screens/slokas/mantras_screen.dart';
import '../../presentation/screens/slokas/stotrams_screen.dart';

import '../../presentation/screens/scriptures/scripture_list_screen.dart';
import '../../presentation/screens/scriptures/scripture_detail_screen.dart';
import '../../presentation/screens/scriptures/chapter_list_screen.dart';
import '../../presentation/screens/scriptures/chapter_reading_screen.dart';
import '../../presentation/screens/rivers/rivers_screen.dart';
import '../../presentation/screens/search/search_screen.dart';
import '../../presentation/screens/favourites/favourites_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/profile/continue_reading_screen.dart';
import '../../presentation/screens/profile/about_screen.dart';
import '../../presentation/screens/japa/japa_challenge_screen.dart';
import '../../presentation/screens/japa/change_mantra_screen.dart';
import '../../presentation/screens/slokas/mantra_detail_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/temples',
            builder: (context, state) => const TempleListScreen(),
            routes: [
              GoRoute(
                path: 'category/:categoryKey',
                builder: (context, state) => JourneyCategoryScreen(
                  categoryKey: state.pathParameters['categoryKey']!,
                ),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) => TempleDetailScreen(
                  templeId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/map',
            builder: (context, state) => const TempleMapScreen(),
          ),
          GoRoute(
            path: '/slokas',
            builder: (context, state) => const SlokaListScreen(),
            routes: [
              GoRoute(
                path: 'category/:categoryKey',
                builder: (context, state) {
                  final key = state.pathParameters['categoryKey']!;
                  switch (key) {
                    case 'mantras':
                      return const MantrasScreen();
                    case 'stotrams':
                      return const StotramsScreen();

                    default:
                      return DevotionalCategoryScreen(categoryKey: key);
                  }
                },
              ),
              GoRoute(
                path: 'detail/:id',
                builder: (context, state) => SlokaDetailScreen(
                  slokaId: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: 'mantra/:id',
                builder: (context, state) => MantraDetailScreen(
                  mantraId: state.pathParameters['id']!,
                ),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) => SlokaDetailScreen(
                  slokaId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/scriptures',
            builder: (context, state) => const ScriptureListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => ScriptureDetailScreen(
                  scriptureId: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: 'chapters',
                    builder: (context, state) => ChapterListScreen(
                      scriptureId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: ':chapterId',
                        builder: (context, state) => ChapterReadingScreen(
                          scriptureId: state.pathParameters['id']!,
                          chapterId: state.pathParameters['chapterId']!,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/rivers',
            builder: (context, state) => const RiversScreen(),
          ),
          GoRoute(
            path: '/search',
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: '/favourites',
            builder: (context, state) => const FavouritesScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/continue-reading',
            builder: (context, state) => const ContinueReadingScreen(),
          ),
          GoRoute(
            path: '/about',
            builder: (context, state) => const AboutScreen(),
          ),
          GoRoute(
            path: '/japa',
            builder: (context, state) => const JapaChallengeScreen(),
            routes: [
              GoRoute(
                path: 'change',
                builder: (context, state) => const ChangeMantraScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

class MainShell extends ConsumerStatefulWidget {
  final Widget child;
  const MainShell({super.key, required this.child});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  final _routes = ['/home', '/temples', '/scriptures', '/slokas', '/profile'];

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    int currentIndex = 0;
    if (location.startsWith('/home') || location.startsWith('/japa')) {
      currentIndex = 0;
    } else if (location.startsWith('/temples')) {
      currentIndex = 1;
    } else if (location.startsWith('/scriptures')) {
      currentIndex = 2;
    } else if (location.startsWith('/slokas')) {
      currentIndex = 3;
    } else if (location.startsWith('/profile') ||
        location.startsWith('/favourites') ||
        location.startsWith('/continue-reading') ||
        location.startsWith('/about')) {
      currentIndex = 4;
    }

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: _buildBottomNavBar(currentIndex),
    );
  }

  Widget _buildBottomNavBar(int currentIndex) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.transparent,
        border: Border(
          top: BorderSide(color: AppColors.cardBorder, width: 1.2),
        ),
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            color: AppColors.darkBg.withOpacity(0.85),
            height: 72 + MediaQuery.of(context).padding.bottom,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                    0, Icons.home_outlined, Icons.home, 'Home', currentIndex),
                _buildNavItem(1, Icons.explore_outlined, Icons.explore,
                    'Journey', currentIndex),
                _buildCenterOmItem(),
                _buildNavItem(2, Icons.menu_book_outlined, Icons.menu_book,
                    'Scriptures', currentIndex),
                _buildNavItem(4, Icons.person_outline, Icons.person, 'Profile',
                    currentIndex),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, IconData activeIcon,
      String label, int currentIndex) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () {
        context.go(_routes[index]);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? AppColors.primary : AppColors.warmGray,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? AppColors.primary : AppColors.warmGray,
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterOmItem() {
    return GestureDetector(
      onTap: () {
        context.go('/slokas');
      },
      child: Transform.translate(
        offset: const Offset(0, -10), // Protrude beautifully above the bar
        child: Container(
          width: 64, // Size 64px as specified
          height: 64, // Size 64px as specified
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [AppColors.goldLight, AppColors.gold],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              // Glow: Gold Shadow as specified
              BoxShadow(
                color: AppColors.gold.withOpacity(0.4),
                blurRadius: 16,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: AppColors.textOnDark.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          child: const Center(
            child: Text(
              'ॐ',
              style: TextStyle(
                fontFamily: 'NotoSerifDevanagari',
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black, // Dark text on gold button
              ),
            ),
          ),
        ),
      ),
    );
  }
}
