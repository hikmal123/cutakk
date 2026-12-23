import 'package:material_ui/material_ui.dart';

import '../data/riwayat_data.dart';
import '../models/pesanan.dart';
import '../theme.dart';

class RiwayatPage extends StatelessWidget {
  const RiwayatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Warna.latar,
        foregroundColor: Warna.cokelat,
        title: Text('Riwayat pesanan', style: gayaJudul.copyWith(fontSize: 24)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: contohRiwayat.length,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (_, index) => KartuPesanan(contohRiwayat[index]),
          ),
        ),
      ),
    );
  }
}

class KartuPesanan extends StatelessWidget {
  final Pesanan pesanan;

  const KartuPesanan(this.pesanan, {super.key});

  static const _kecil = TextStyle(fontSize: 12, color: Warna.redup);
  static const _tebal = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: Warna.cokelat,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(pesanan.waktu, style: _tebal),
          Text(pesanan.nomor, style: _kecil),
          const SizedBox(height: 12),
          for (final item in pesanan.items)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                item,
                style: const TextStyle(fontSize: 13, color: Warna.cokelat),
              ),
            ),
          const Divider(height: 24, color: Warna.krem),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(pesanan.metode, style: _kecil),
              Text(pesanan.total, style: _tebal.copyWith(fontSize: 15)),
            ],
          ),
        ],
      ),
    );
  }
}
