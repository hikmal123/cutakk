import 'package:material_ui/material_ui.dart';

/// Kerangka halaman yang bisa digulir. Lebar isi dibatasi 440 piksel supaya
/// tetap rapi di layar lebar.
class HalamanTengah extends StatelessWidget {
  final Widget child;

  const HalamanTengah({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
