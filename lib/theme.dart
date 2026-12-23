import 'package:material_ui/material_ui.dart';

/// Warna utama CUTAKK, dipakai bersama di semua halaman.
class Warna {
  static const Color latar = Color(0xFFFAF6EF);
  static const Color krem = Color(0xFFEEE4D6);
  static const Color cokelat = Color(0xFF39271F);
  static const Color redup = Color(0xFF806C5C);
  static const Color galat = Color(0xFFA83A2C);
}

/// Tema global Material 3.
final ThemeData temaCutakk = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF704632),
    error: Warna.galat,
  ),
  scaffoldBackgroundColor: Warna.latar,
);

/// Gaya judul halaman.
const TextStyle gayaJudul = TextStyle(
  fontFamily: 'serif',
  fontSize: 30,
  fontWeight: FontWeight.w600,
  color: Warna.cokelat,
);
