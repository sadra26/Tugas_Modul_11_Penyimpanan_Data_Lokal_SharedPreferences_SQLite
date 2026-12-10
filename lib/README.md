# Buku Catatan Pribadi

Proyek mandiri Pertemuan 11 — Pemrograman Mobile (INF23531), Program Studi Informatika, FST, Universitas Muhammadiyah Sidoarjo.

## Identitas

| | |
|---|---|
| Nama | **Al-Zastrouw Mulla Sadra** |
| NIM | **241080200052** |
| Mata Kuliah | Pemrograman Mobile (INF23531) |
| Dosen Pengampu | Dr. Mochamad Alfan Rosid, S.Kom., M.Kom. |

## Deskripsi

Aplikasi Flutter untuk menyimpan catatan pribadi secara lokal di perangkat. Data tetap ada walaupun aplikasi ditutup dan tanpa koneksi internet.

## Fitur

| Fitur | Teknologi |
|---|---|
| Tambah, lihat, edit, dan hapus catatan (CRUD lengkap) | SQLite (`sqflite`) |
| Nama pemilik buku dan mode gelap tersimpan permanen | SharedPreferences |
| Validasi judul (tidak boleh kosong, maksimal 50 karakter) | Unit test (`flutter_test`) |
| Konfirmasi sebelum menghapus catatan | `AlertDialog` |

## Struktur Proyek

```
lib/
├── main.dart                      # Titik masuk, tema terang/gelap
├── models/catatan.dart            # Model Catatan (toMap / fromMap)
├── services/
│   ├── database_helper.dart       # CRUD SQLite
│   └── prefs_service.dart         # SharedPreferences
├── utils/validators.dart          # Fungsi validasi (diuji unit test)
└── screens/halaman_catatan.dart   # UI daftar + form + pengaturan
test/
├── validators_test.dart
└── catatan_test.dart
```

## Cara Menjalankan

### Prasyarat

- Flutter SDK 3.x atau lebih baru (`flutter doctor`)
- Emulator Android atau HP Android

### Langkah

1. Clone repositori ini, atau buat proyek baru dengan nama **buku_catatan**:

   ```bash
   flutter create buku_catatan
   cd buku_catatan
   ```

   Nama proyek harus `buku_catatan` karena berkas test mengimpor `package:buku_catatan/...`.

2. Tambahkan package:

   ```bash
   flutter pub add shared_preferences sqflite path
   ```

3. Salin folder `lib/` dan `test/` dari repositori ini ke proyek (timpa isi lama).

4. Jalankan aplikasi:

   ```bash
   flutter run
   ```

### Menjalankan Unit Test

```bash
flutter test
```

Jika semua uji lulus, terminal menampilkan `All tests passed!`.

## Cara Menggunakan

1. Tekan tombol **+** untuk menambah catatan (judul wajib diisi).
2. Tekan ikon **pensil** atau ketuk catatan untuk mengubahnya.
3. Tekan ikon **tempat sampah** untuk menghapus (akan diminta konfirmasi).
4. Tekan ikon **gerigi** di AppBar untuk mengubah nama pemilik buku dan mode gelap.
5. Tutup aplikasi sepenuhnya lalu buka lagi: catatan, nama, dan tema tetap tersimpan.

## Kesalahan Umum

| Gejala | Solusi |
|---|---|
| `no such table: catatan` | Hapus aplikasi dari emulator lalu pasang ulang |
| Test gagal: `Target of URI doesn't exist: 'package:buku_catatan/...'` | Nama proyek bukan `buku_catatan`; sesuaikan import di `test/` |
| `flutter test` tidak berjalan | Berkas uji harus di folder `test/` dan berakhiran `_test.dart` |
