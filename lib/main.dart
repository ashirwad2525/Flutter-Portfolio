import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/constants.dart';
import 'portfolio_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ashirwad Kathavate — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.dark(
          background: AKColors.bg,
          surface: AKColors.surface,
          primary: AKColors.accent,
        ),
        scaffoldBackgroundColor: AKColors.bg,
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AKColors.accent,
          selectionColor: Color(0x33E8FF47),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.zero),
        ),
      ),
      home: const PortfolioPage(),
    );
  }
}
