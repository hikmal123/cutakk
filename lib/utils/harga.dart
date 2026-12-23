// Fungsi perhitungan biaya layanan dan total pembayaran.

/// Menghitung biaya layanan sebesar 5% dari [subtotal], dibulatkan ke rupiah terdekat.
int hitungBiayaLayanan(int subtotal) {
  if (subtotal <= 0) return 0;
  return (subtotal * 5 / 100).round();
}

/// Menghitung total pembayaran dari [subtotal] ditambah biaya layanan.
int hitungTotal(int subtotal) {
  return subtotal + hitungBiayaLayanan(subtotal);
}
