import 'package:buku_catatan/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Validators.validasiJudul', () {
    test('judul null ditolak', () {
      expect(Validators.validasiJudul(null), isNotNull);
    });

    test('judul kosong ditolak', () {
      expect(Validators.validasiJudul(''), 'Judul tidak boleh kosong');
    });

    test('judul hanya spasi ditolak', () {
      expect(Validators.validasiJudul('   '), 'Judul tidak boleh kosong');
    });

    test('judul normal diterima', () {
      expect(Validators.validasiJudul('Belanja bulanan'), isNull);
    });

    test('judul lebih dari 50 karakter ditolak', () {
      expect(Validators.validasiJudul('a' * 51), isNotNull);
    });

    test('judul tepat 50 karakter diterima', () {
      expect(Validators.validasiJudul('a' * 50), isNull);
    });
  });

  group('Validators.namaPemilik', () {
    test('nama kosong menjadi Tamu', () {
      expect(Validators.namaPemilik('  '), 'Tamu');
      expect(Validators.namaPemilik(null), 'Tamu');
    });

    test('nama dipangkas spasinya', () {
      expect(Validators.namaPemilik('  Budi '), 'Budi');
    });
  });
}
