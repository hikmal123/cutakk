import '../models/pesanan.dart';

/// Data contoh Sprint 1. Di Sprint 2 diganti data dari Cloud Firestore.
const List<Pesanan> contohRiwayat = [
  Pesanan(
    nomor: 'CTK-161126-001',
    waktu: '16 Nov 2026 • 09:41',
    items: ['1× Kopi Gula Aren', '1× Pastry'],
    metode: 'Cash',
    total: 'Rp 30.000',
  ),
  Pesanan(
    nomor: 'CTK-121126-004',
    waktu: '12 Nov 2026 • 12:15',
    items: ['1× Nasi Goreng', '1× Es Teh'],
    metode: 'QRIS',
    total: 'Rp 31.000',
  ),
  Pesanan(
    nomor: 'CTK-081126-002',
    waktu: '8 Nov 2026 • 15:30',
    items: ['1× Cheesecake', '1× Matcha'],
    metode: 'Transfer',
    total: 'Rp 45.000',
  ),
];
