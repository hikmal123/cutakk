import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:praktikum_interaktif/main.dart';

Future<void> tekan(WidgetTester tester, String teks) async {
  await tester.ensureVisible(find.text(teks));
  await tester.pumpAndSettle();
  await tester.tap(find.text(teks));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('login kosong menampilkan pesan error', (tester) async {
    await tester.pumpWidget(const CutakkApp());
    await tekan(tester, 'Get Started');
    await tekan(tester, 'Masuk');

    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Kata sandi wajib diisi'), findsOneWidget);
  });

  testWidgets('alur Login, Home, Riwayat, lalu Logout', (tester) async {
    await tester.pumpWidget(const CutakkApp());
    await tekan(tester, 'Get Started');
    await tester.enterText(find.byType(TextFormField).at(0), 'rani@email.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia1');
    await tekan(tester, 'Masuk');
    expect(find.text('Mau pesan apa hari ini?'), findsOneWidget);

    await tekan(tester, 'Profile');
    await tekan(tester, 'Riwayat pesanan');
    expect(find.text('CTK-161126-001'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tekan(tester, 'Logout');
    expect(find.text('Selamat datang kembali.'), findsOneWidget);
  });

  testWidgets('daftar akun baru membuka Home', (tester) async {
    await tester.pumpWidget(const CutakkApp());
    await tekan(tester, 'Get Started');
    await tekan(tester, 'Belum punya akun? Daftar');
    final kolom = find.byType(TextFormField);
    await tester.enterText(kolom.at(0), 'Rani');
    await tester.enterText(kolom.at(1), 'rani@email.com');
    await tester.enterText(kolom.at(2), 'rahasia1');
    await tester.enterText(kolom.at(3), 'rahasia1');
    await tekan(tester, 'Buat Akun');
    expect(find.text('Mau pesan apa hari ini?'), findsOneWidget);
  });
}
