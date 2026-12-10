import 'package:buku_catatan/models/catatan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('toMap lalu fromMap menghasilkan data yang sama', () {
    const asli = Catatan(id: 7, judul: 'Tugas', isi: 'Kumpulkan ke LMS');
    final salinan = Catatan.fromMap(asli.toMap());

    expect(salinan.id, 7);
    expect(salinan.judul, 'Tugas');
    expect(salinan.isi, 'Kumpulkan ke LMS');
  });

  test('catatan baru belum punya id', () {
    const baru = Catatan(judul: 'Baru', isi: '');
    expect(baru.toMap()['id'], isNull);
  });
}
