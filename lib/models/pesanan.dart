/// Satu pesanan di halaman Riwayat pesanan.
class Pesanan {
  final String nomor;
  final String waktu;
  final List<String> items;
  final String metode;
  final String total;

  const Pesanan({
    required this.nomor,
    required this.waktu,
    required this.items,
    required this.metode,
    required this.total,
  });
}
