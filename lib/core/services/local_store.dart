import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Cihazdaki tek kayıt yeri. Okuma ve yazma hataları oyunu asla durdurmaz.
class LocalStore {
  const LocalStore();

  /// Kayıt yoksa, bozuksa ya da beklenen biçimde değilse boş harita döner.
  Future<Map<String, dynamic>> readMap(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.get(key);
      if (raw is! String) return {};
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : {};
    } catch (_) {
      return {};
    }
  }

  Future<bool> writeMap(String key, Map<String, dynamic> value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.setString(key, jsonEncode(value));
    } catch (_) {
      return false;
    }
  }
}
