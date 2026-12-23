import 'package:flutter_test/flutter_test.dart';
import 'package:praktikum_interaktif/utils/harga.dart';

void main() {
  test('hitungBiayaLayanan menghitung 5% dari subtotal Rp54.000', () {
    expect(hitungBiayaLayanan(54000), 2700);
  });

  test('hitungTotal menjumlahkan subtotal Rp54.000 dan biaya layanan Rp2.700', () {
    expect(hitungTotal(54000), 56700);
  });

  test('hitungBiayaLayanan membulatkan ke rupiah terdekat dan konsisten pada total', () {
    expect(hitungBiayaLayanan(150), 8);
    expect(hitungTotal(150), 158);
    expect(hitungBiayaLayanan(0), 0);
    expect(hitungTotal(0), 0);
  });
}
