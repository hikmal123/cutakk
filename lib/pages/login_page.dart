import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../utils/validasi.dart';
import '../widgets/halaman_tengah.dart';
import '../widgets/kolom_isian.dart';
import '../widgets/tombol_utama.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _kataSandi = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _kataSandi.dispose();
    super.dispose();
  }

  void _masuk() {
    if (!_formKey.currentState!.validate()) return;

    // TODO Sprint 2: ganti dengan login Firebase Authentication.
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return HalamanTengah(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            ClipOval(
              child: Image.asset(
                'assets/menu/logo.jpeg',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Selamat datang kembali.',
              textAlign: TextAlign.center,
              style: gayaJudul,
            ),
            const SizedBox(height: 8),
            const Text(
              'Masuk untuk melanjutkan pesananmu.',
              style: TextStyle(fontSize: 12, color: Warna.redup),
            ),
            const SizedBox(height: 32),
            KolomIsian(
              label: 'Email',
              petunjuk: 'nama@email.com',
              controller: _email,
              validator: validasiEmail,
              jenisInput: TextInputType.emailAddress,
            ),
            KolomIsian(
              label: 'Kata sandi',
              petunjuk: 'Masukkan kata sandi',
              controller: _kataSandi,
              validator: validasiKataSandi,
              kataSandi: true,
            ),
            const SizedBox(height: 12),
            TombolUtama(label: 'Masuk', onPressed: _masuk),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/daftar'),
              child: const Text(
                'Belum punya akun? Daftar',
                style: TextStyle(color: Warna.cokelat),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
