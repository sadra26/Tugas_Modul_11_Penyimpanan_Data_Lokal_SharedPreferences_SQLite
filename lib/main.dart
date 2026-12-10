import 'package:flutter/material.dart';

import 'screens/halaman_catatan.dart';
import 'services/prefs_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = PrefsService();
  final nama = await prefs.getNama();
  final gelap = await prefs.getDarkMode();
  runApp(MyApp(namaAwal: nama, darkAwal: gelap));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.namaAwal, required this.darkAwal});

  final String namaAwal;
  final bool darkAwal;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _prefs = PrefsService();
  late bool _dark = widget.darkAwal;

  Future<void> _ubahTema(bool nilai) async {
    setState(() => _dark = nilai);
    await _prefs.setDarkMode(nilai); // simpan ke SharedPreferences
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buku Catatan Pribadi',
      debugShowCheckedModeBanner: false,
      themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      home: HalamanCatatan(
        namaAwal: widget.namaAwal,
        darkMode: _dark,
        onDarkModeChanged: _ubahTema,
      ),
    );
  }
}
