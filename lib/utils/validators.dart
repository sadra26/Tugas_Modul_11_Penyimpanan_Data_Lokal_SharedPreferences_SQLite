/// Fungsi validasi murni (tanpa Flutter/DB) agar mudah diuji dengan unit test.
class Validators {
  static const int maksJudul = 50;

  /// Mengembalikan pesan error, atau null jika judul valid.
  static String? validasiJudul(String? judul) {
    if (judul == null || judul.trim().isEmpty) {
      return 'Judul tidak boleh kosong';
    }
    if (judul.trim().length > maksJudul) {
      return 'Judul maksimal $maksJudul karakter';
    }
    return null;
  }

  /// Nama pemilik buku; jika kosong dipakai nama bawaan "Tamu".
  static String namaPemilik(String? nama) {
    final bersih = nama?.trim() ?? '';
    return bersih.isEmpty ? 'Tamu' : bersih;
  }
}
