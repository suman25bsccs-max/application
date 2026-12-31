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
}
