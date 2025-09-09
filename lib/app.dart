import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/config/routes/app_routes.dart';
import 'package:shartflix/config/routes/route_names.dart';
import 'package:shartflix/core/theme/app_theme.dart';
import 'package:shartflix/generated/l10n/app_localizations.dart';
import 'package:shartflix/core/providers/language_provider.dart';
import 'package:shartflix/core/providers/theme_provider.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(languageProvider);
    final themeMode = ref.watch(themeProvider);
    
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      title: 'Shartflix',
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English
        Locale('tr', ''), // Turkish
      ],
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,      
      themeMode: themeMode,      
      initialRoute: RouteNames.splash,
      onGenerateRoute:
          AppRoutes.generateRoute,
    );
  }
}