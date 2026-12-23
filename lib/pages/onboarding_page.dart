import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../widgets/halaman_tengah.dart';
import '../widgets/tombol_utama.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return HalamanTengah(
      child: Column(
        children: [
          const Text(
            'COFFEE • COMFORT • CONNECTION',
            style: TextStyle(fontSize: 10, color: Warna.redup),
          ),
          const SizedBox(height: 36),
          ClipOval(
            child: Image.asset(
              'assets/menu/logo.jpeg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            'Delicious Moments\nStart Here',
            textAlign: TextAlign.center,
            style: gayaJudul.copyWith(fontSize: 36, height: 1.1),
          ),
          const SizedBox(height: 18),
          const Text(
            'Kopi favorit, sajian hangat, dan waktu berkualitas. '
            'Semua dalam satu tempat.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, height: 1.5, color: Warna.redup),
          ),
          const SizedBox(height: 56),
          TombolUtama(
            label: 'Get Started',
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
    );
  }
}
