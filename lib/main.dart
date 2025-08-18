import 'package:flutter/material.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/providers/search_provider.dart';
import 'package:news_app/providers/source_provider.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/home/home_screen.dart';
import 'package:news_app/utils/app_routes.dart';
import 'package:news_app/utils/app_theme.dart';
import 'package:provider/provider.dart';
import 'l10n/app_localizations.dart';
void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider(),),
        ChangeNotifierProvider(create: (context) => LanguageProvider(),),
        ChangeNotifierProvider(create: (context) => SearchProvider(),),
        ChangeNotifierProvider(create: (context) => SourceProvider(),)
      ],
      child:  MyApp()));
}

class MyApp extends StatelessWidget {
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    LanguageProvider languageProvider=Provider.of<LanguageProvider>(context);
    SearchProvider searchProvider=Provider.of<SearchProvider>(context);
    SourceProvider sourceProvider=Provider.of<SourceProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:HomeScreen(),
      theme: AppTheme.lightMode,
      darkTheme: AppTheme.darkMode,
      themeMode: themeProvider.theme,
      routes: {
        AppRoutes.homeScreen:(context)=>HomeScreen(),
        // AppRoutes.allCategories:(context)=>AllCategories(),
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),

    );
  }

}

