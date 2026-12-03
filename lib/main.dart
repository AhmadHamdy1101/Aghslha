import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/utils/colors.dart';
import 'features/splash/presentation/pages/splash_onboarding_page.dart';

void main() {
  runApp(const AghselhaApp());
}

class AghselhaApp extends StatelessWidget {
  const AghselhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AGHSELHA | اغسلها',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('ar', ''),
      ],
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.lightBlueBg,
        primaryColor: AppColors.primaryBlue,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryBlue),
      ),
      home: const SplashOnboardingPage(),
    );
  }
}
