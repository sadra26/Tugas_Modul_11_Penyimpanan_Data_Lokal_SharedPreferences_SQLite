import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/validators.dart';

/// Service SharedPreferences: nama pemilik buku dan pilihan mode gelap.
class PrefsService {
  static const _kNama = 'nama_pemilik';
  static const _kDarkMode = 'dark_mode';

  Future<String> getNama() async {
    final prefs = await SharedPreferences.getInstance();
    return Validators.namaPemilik(prefs.getString(_kNama));
  }

  Future<void> setNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kNama, Validators.namaPemilik(nama));
  }

  Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kDarkMode) ?? false;
  }

  Future<void> setDarkMode(bool nilai) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kDarkMode, nilai);
  }
}
