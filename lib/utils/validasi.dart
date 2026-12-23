// Fungsi validasi form. Mengembalikan pesan error, atau null jika valid.

String? validasiNama(String? nilai) {
  if (nilai == null || nilai.trim().isEmpty) return 'Nama wajib diisi';
  return null;
}

String? validasiEmail(String? nilai) {
  final email = nilai?.trim() ?? '';
  if (email.isEmpty) return 'Email wajib diisi';

  final pola = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
  if (!pola.hasMatch(email)) {
    return 'Format email belum benar. Contoh: nama@email.com';
  }
  return null;
}

String? validasiKataSandi(String? nilai) {
  if (nilai == null || nilai.isEmpty) return 'Kata sandi wajib diisi';
  if (nilai.length < 6) return 'Kata sandi minimal 6 karakter';
  return null;
}

String? validasiKonfirmasi(String? nilai, String kataSandi) {
  if (nilai == null || nilai.isEmpty) return 'Ulangi kata sandi';
  if (nilai != kataSandi) return 'Konfirmasi kata sandi tidak sama';
  return null;
}
