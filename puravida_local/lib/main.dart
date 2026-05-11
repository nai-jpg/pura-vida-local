import 'package:flutter/material.dart';
import 'widgets/theme.dart';
import 'screens/splash_page.dart';
import 'screens/home_page.dart';

void main() {
  runApp(const PuraVidaLocalApp());
}

class PuraVidaLocalApp extends StatelessWidget {
  const PuraVidaLocalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pura Vida Local',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
