import 'package:flutter/material.dart';

import '../models/catatan.dart';
import '../services/database_helper.dart';
import '../services/prefs_service.dart';
import '../utils/validators.dart';

class HalamanCatatan extends StatefulWidget {
  const HalamanCatatan({
    super.key,
    required this.namaAwal,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  final String namaAwal;
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  State<HalamanCatatan> createState() => _HalamanCatatanState();
}

class _HalamanCatatanState extends State<HalamanCatatan> {
  final _db = DatabaseHelper.instance;
  final _prefs = PrefsService();

  List<Catatan> _daftar = [];
  late String _nama;

  @override
  void initState() {
    super.initState();
    _nama = widget.namaAwal;
    _muat();
  }

  // READ
  Future<void> _muat() async {
    final data = await _db.semua();
    if (!mounted) return;
    setState(() => _daftar = data);
  }

  // CREATE + UPDATE (satu form; jika `lama` ada berarti mode edit)
  Future<void> _formCatatan({Catatan? lama}) async {
    final formKey = GlobalKey<FormState>();
    final judulCtrl = TextEditingController(text: lama?.judul ?? '');
    final isiCtrl = TextEditingController(text: lama?.isi ?? '');

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(lama == null ? 'Catatan Baru' : 'Edit Catatan'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: judulCtrl,
                validator: Validators.validasiJudul,
                decoration: const InputDecoration(labelText: 'Judul'),
              ),
              TextFormField(
                controller: isiCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Isi'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;
              final c = Catatan(
                id: lama?.id,
                judul: judulCtrl.text.trim(),
                isi: isiCtrl.text.trim(),
              );
              if (lama == null) {
                await _db.tambah(c);
              } else {
                await _db.ubah(c);
              }
              if (ctx.mounted) Navigator.pop(ctx);
              await _muat();
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  // DELETE (dengan konfirmasi)
  Future<void> _hapus(Catatan c) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus catatan?'),
        content: Text('"${c.judul}" akan dihapus permanen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ya == true) {
      await _db.hapus(c.id!);
      await _muat();
    }
  }

  // SharedPreferences: nama pemilik + mode gelap
  Future<void> _dialogPengaturan() async {
    final namaCtrl = TextEditingController(text: _nama);
    var gelap = widget.darkMode;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          title: const Text('Pengaturan'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: namaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama pemilik buku',
                ),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Mode Gelap'),
                value: gelap,
                onChanged: (v) {
                  setDialog(() => gelap = v);
                  widget.onDarkModeChanged(v); // disimpan di MyApp
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Tutup'),
            ),
            ElevatedButton(
              onPressed: () async {
                final nama = Validators.namaPemilik(namaCtrl.text);
                await _prefs.setNama(nama);
                if (!mounted) return;
                setState(() => _nama = nama);
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Simpan Nama'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buku Catatan $_nama'),
        actions: [
          IconButton(
            tooltip: 'Pengaturan',
            icon: const Icon(Icons.settings),
            onPressed: _dialogPengaturan,
          ),
        ],
      ),
      body: _daftar.isEmpty
          ? const Center(child: Text('Belum ada catatan.'))
          : ListView.builder(
              itemCount: _daftar.length,
              itemBuilder: (_, i) {
                final c = _daftar[i];
                return ListTile(
                  title: Text(c.judul),
                  subtitle: Text(c.isi),
                  onTap: () => _formCatatan(lama: c),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Edit',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _formCatatan(lama: c),
                      ),
                      IconButton(
                        tooltip: 'Hapus',
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _hapus(c),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _formCatatan(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
