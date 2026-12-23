# CUTAKK

Aplikasi katalog dan pemesanan kafe berbasis Flutter. Proyek capstone Pemrograman Mobile (INF23531), Informatika, Universitas Muhammadiyah Sidoarjo. Aplikasi ini melanjutkan proyek UTS kelompok: [Tugas-UTS-](https://github.com/NathasyaDyah/Tugas-UTS-).

## Status

**Sprint 1: rangka aplikasi.** Semua halaman utama tampil dengan data contoh, navigasi dan tema sudah berjalan. Login dan pendaftaran baru memeriksa isian form, belum terhubung ke Firebase.

| Fitur | Sprint 1 | Rencana Sprint 2 |
|---|---|---|
| Daftar, login, logout | Tampilan dan validasi form | Firebase Authentication |
| Katalog, kategori, pencarian | Berjalan dengan data lokal | Data dari Cloud Firestore |
| Favorit | Berjalan selama aplikasi terbuka | Tersimpan per akun |
| Keranjang | Tambah, ubah jumlah, hapus | CRUD tersimpan di Firestore |
| Pembayaran dan struk | Simulasi | Pesanan tersimpan |
| Riwayat pesanan | Data contoh | Data pesanan pengguna |

## Desain

Wireframe dan desain layar: [Figma](https://www.figma.com/design/tm8IemKCi1avSUkgmN9E5J/Untitled?node-id=6-1783)

## Struktur folder

```
lib/
├─ main.dart     titik masuk dan rute halaman
├─ theme.dart    warna dan tema global
├─ data/         data contoh
├─ models/       bentuk data
├─ pages/        satu berkas per halaman
├─ services/     akses data (diisi di Sprint 2)
├─ utils/        fungsi validasi
└─ widgets/      komponen yang dipakai ulang
```

## Cara menjalankan

Membutuhkan Flutter 3.47 atau lebih baru.

```bash
git clone https://github.com/hikmal123/cutakk.git
cd cutakk
flutter pub get
flutter run
```

Menjalankan pengujian:

```bash
flutter test
```

## Rencana pembagian tugas

| Anggota | Tugas |
|---|---|
| Muhammad Hikmal Fadian | Koordinator, repositori, halaman Onboarding dan Riwayat pesanan |
| Salendra Rakha Wijaya | Programmer utama, Firebase, CRUD keranjang |
| Zazqya Wachda Zahara | Data dan foto menu |
| Elma Ardelia | Dokumentasi dan laporan |
| Nathasya Dyah Ayu Anggraeni | Pengujian dan ikon aplikasi |

## Alur kerja

Setiap anggota bekerja di cabang sendiri, lalu perubahannya digabung ke `main` lewat Pull Request.
