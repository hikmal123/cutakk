import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import '../utils/validasi.dart';
import '../widgets/halaman_tengah.dart';
import '../widgets/kolom_isian.dart';
import '../widgets/tombol_utama.dart';

class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _email = TextEditingController();
  final _kataSandi = TextEditingController();
  final _konfirmasi = TextEditingController();

  @override
  void dispose() {
    _nama.dispose();
    _email.dispose();
    _kataSandi.dispose();
    _konfirmasi.dispose();
    super.dispose();
  }

  void _buatAkun() {
    if (!_formKey.currentState!.validate()) return;

    // TODO Sprint 2: ganti dengan pendaftaran Firebase Authentication.
    Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return HalamanTengah(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Buat akunmu.', style: gayaJudul),
            const SizedBox(height: 8),
            const Text(
              'Simpan favorit dan pesananmu di satu tempat.',
              style: TextStyle(fontSize: 12, color: Warna.redup),
            ),
            const SizedBox(height: 28),
            KolomIsian(
              label: 'Nama lengkap',
              petunjuk: 'Nama kamu',
              controller: _nama,
              validator: validasiNama,
            ),
            KolomIsian(
              label: 'Email',
              petunjuk: 'nama@email.com',
              controller: _email,
              validator: validasiEmail,
              jenisInput: TextInputType.emailAddress,
            ),
            KolomIsian(
              label: 'Kata sandi',
              petunjuk: 'Buat kata sandi',
              controller: _kataSandi,
              validator: validasiKataSandi,
              kataSandi: true,
              bantuan: 'Minimal 6 karakter',
            ),
            KolomIsian(
              label: 'Konfirmasi kata sandi',
              petunjuk: 'Ulangi kata sandi',
              controller: _konfirmasi,
              validator: (nilai) => validasiKonfirmasi(nilai, _kataSandi.text),
              kataSandi: true,
            ),
            const SizedBox(height: 12),
            TombolUtama(label: 'Buat Akun', onPressed: _buatAkun),
            const SizedBox(height: 12),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Sudah punya akun? Masuk',
                  style: TextStyle(color: Warna.cokelat),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
