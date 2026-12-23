import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum_interaktif/utils/validasi.dart';

void main() {
  test('email salah format ditolak, email benar diterima', () {
    expect(validasiEmail('rani@email'), isNotNull);
    expect(validasiEmail(''), 'Email wajib diisi');
    expect(validasiEmail('rani@email.com'), isNull);
  });

  test('kata sandi minimal 6 karakter', () {
    expect(validasiKataSandi('12345'), 'Kata sandi minimal 6 karakter');
    expect(validasiKataSandi('123456'), isNull);
  });

  test('konfirmasi harus sama dengan kata sandi', () {
    expect(validasiKonfirmasi('abcdeg', 'abcdef'), isNotNull);
    expect(validasiKonfirmasi('abcdef', 'abcdef'), isNull);
  });
}
