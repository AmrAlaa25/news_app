import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/App_Routes.dart';
import 'package:news_app/core/utils/appTheme.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/providers/language_provider.dart';
import 'package:news_app/providers/theme_provider.dart';
import 'package:news_app/ui/modules/Home/layout_screen.dart';
import 'package:news_app/ui/modules/splash/screens/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {

    var languageProvider = Provider.of<LanguageProvider>(context);
    var themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
    debugShowCheckedModeBanner:false ,
      locale: Locale(languageProvider.appLanguage),
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme:AppTheme.lightTheme,
      darkTheme:AppTheme.darkTheme,
      themeMode:themeProvider.appTheme,
      initialRoute:AppRoutes.splashScreen,
      routes:{
        AppRoutes.homeScreen:(context) =>LayOutScreen(),
        AppRoutes.splashScreen:(context) =>SplashScreen(),
      } ,
    );
  }
}
