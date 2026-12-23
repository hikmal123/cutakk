import 'package:material_ui/material_ui.dart';

import 'pages/daftar_page.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/riwayat_page.dart';
import 'theme.dart';

void main() {
  runApp(const CutakkApp());
}

class CutakkApp extends StatelessWidget {
  const CutakkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CUTAKK',
      debugShowCheckedModeBanner: false,
      theme: temaCutakk,
      initialRoute: '/',
      routes: {
        '/': (_) => const OnboardingPage(),
        '/login': (_) => const LoginPage(),
        '/daftar': (_) => const DaftarPage(),
        '/home': (_) => const HomePage(),
        '/riwayat': (_) => const RiwayatPage(),
      },
    );
  }
}
