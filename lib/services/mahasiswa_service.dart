import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class MahasiswaService {
  static const String _prefsKey = 'submissions';

  static Future<List<Map<String, dynamic>>> getAllMahasiswa() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? raw = prefs.getStringList(_prefsKey);
    if (raw != null) {
      return raw.map((s) => jsonDecode(s) as Map<String, dynamic>).toList();
    }
    return [];
  }

  static Future<void> addMahasiswa(Map<String, dynamic> data) async {
    final items = await getAllMahasiswa();
    items.insert(0, data);
    await _saveAll(items);
  }

  static Future<void> updateMahasiswa(int index, Map<String, dynamic> data) async {
    final items = await getAllMahasiswa();
    if (index >= 0 && index < items.length) {
      items[index] = data;
      await _saveAll(items);
    }
  }

  static Future<void> deleteMahasiswa(int index) async {
    final items = await getAllMahasiswa();
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
      await _saveAll(items);
    }
  }

  static Future<void> _saveAll(List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> raw = items.map((m) => jsonEncode(m)).toList();
    await prefs.setStringList(_prefsKey, raw);
  }
}
