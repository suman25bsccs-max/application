import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/leak_report.dart';

class LeakStorageService {
  Future<List<LeakReport>> loadReports() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.reportsStorageKey);
    if (raw == null || raw.isEmpty) return [];

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(LeakReport.fromJson)
        .toList();
  }

  Future<void> saveReports(List<LeakReport> reports) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(reports.map((report) => report.toJson()).toList());
    await prefs.setString(AppConstants.reportsStorageKey, encoded);
  }

  Future<List<Map<String, String>>?> loadSensors() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.sensorsStorageKey);
    if (raw == null || raw.isEmpty) return null;

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map((item) => item.map((k, v) => MapEntry(k, v?.toString() ?? '')))
        .toList();
  }

  Future<void> saveSensors(List<Map<String, String>> sensors) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.sensorsStorageKey, jsonEncode(sensors));
  }

  Future<String?> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.themeModeStorageKey);
  }

  Future<void> saveThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.themeModeStorageKey, mode);
  }
}
