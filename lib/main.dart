import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'data/services/notification_service.dart';
import 'presentation/providers/app_providers.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Hive offline storage
  await Hive.initFlutter();

  // Timezones for notifications
  tz.initializeTimeZones();

  // Notifications
  await NotificationService().init();

  // Localization
  await EasyLocalization.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final savedLang = prefs.getString('language') ?? 'en';

  runApp(
    ProviderScope(
      overrides: [
        languageProvider.overrideWith((ref) => savedLang),
      ],
      child: EasyLocalization(
        supportedLocales: const [
          Locale('en'),
          Locale('te'),
          Locale('hi'),
          Locale('ta'),
          Locale('kn'),
          Locale('ml'),
        ],
        path: 'assets/l10n',
        fallbackLocale: const Locale('en'),
        startLocale: Locale(savedLang),
        child: const SanatanaDarshanApp(),
      ),
    ),
  );
}

class SanatanaDarshanApp extends ConsumerWidget {
  const SanatanaDarshanApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final isDark = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Sanatana Darshan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      routerConfig: router,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
    );
  }
}
