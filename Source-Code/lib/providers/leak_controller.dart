import 'package:flutter/foundation.dart';

import '../models/leak_report.dart';
import '../services/leak_storage_service.dart';

class LeakController extends ChangeNotifier {
  LeakController({LeakStorageService? storage})
      : _storage = storage ?? LeakStorageService();

  final LeakStorageService _storage;

  final List<LeakReport> _reports = [];
  final List<Map<String, String>> _sensors = [
    {'id': 'SN-101', 'floor': 'Ground', 'room': 'Living Room', 'status': 'Normal', 'battery': '96%'},
    {'id': 'SN-102', 'floor': 'Ground', 'room': 'Kitchen', 'status': 'Warning', 'battery': '88%'},
    {'id': 'SN-104', 'floor': 'Ground', 'room': 'Bathroom', 'status': 'Normal', 'battery': '94%'},
    {'id': 'SN-205', 'floor': 'First', 'room': 'Utility Room', 'status': 'Normal', 'battery': '76%'},
    {'id': 'SN-305', 'floor': 'Second', 'room': 'Terrace', 'status': 'Normal', 'battery': '91%'},
  ];
  bool _isLoading = false;
  bool _valveOpen = true;
  bool _pushAlerts = true;
  bool _autoShutoff = true;
  bool _offlineBackup = true;
  String _themeMode = 'system'; // 'system' | 'light' | 'dark'
  LeakStatus? _statusFilter;
  final Set<String> _readReportIds = {};

  List<LeakReport> get reports => List.unmodifiable(_reports);
  List<Map<String, String>> get sensors => List.unmodifiable(_sensors);
  bool get isLoading => _isLoading;
  bool get valveOpen => _valveOpen;
  bool get pushAlerts => _pushAlerts;
  bool get autoShutoff => _autoShutoff;
  bool get offlineBackup => _offlineBackup;
  String get themeMode => _themeMode;
  LeakStatus? get statusFilter => _statusFilter;

  Future<void> setThemeMode(String mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode);
  }

  void setPushAlerts(bool value) {
    _pushAlerts = value;
    notifyListeners();
  }

  void setAutoShutoff(bool value) {
    _autoShutoff = value;
    notifyListeners();
  }

  void setOfflineBackup(bool value) {
    _offlineBackup = value;
    notifyListeners();
  }

  int get unreadCount =>
      _reports.where((report) => !_readReportIds.contains(report.id)).length;

  bool isReportRead(String id) => _readReportIds.contains(id);

  void markAsRead(String id) {
    if (_readReportIds.add(id)) {
      notifyListeners();
    }
  }

  void markAllAsRead() {
    final before = _readReportIds.length;
    _readReportIds.addAll(_reports.map((report) => report.id));
    if (_readReportIds.length != before) {
      notifyListeners();
    }
  }

  void setValveOpen(bool open) {
    if (_valveOpen == open) return;
    _valveOpen = open;
    notifyListeners();
  }

  List<Map<String, String>> sensorsForRoom(String floor, String room) {
    return _sensors
        .where((s) => s['floor'] == floor && s['room'] == room)
        .toList();
  }

  Future<void> addSensor({
    required String id,
    required String floor,
    required String room,
  }) async {
    _sensors.insert(0, {
      'id': id.trim(),
      'floor': floor,
      'room': room,
      'status': 'Normal',
      'battery': '100%',
    });
    notifyListeners();
    await _storage.saveSensors(_sensors);
  }

  Future<void> removeSensor(String id) async {
    _sensors.removeWhere((s) => s['id'] == id);
    notifyListeners();
    await _storage.saveSensors(_sensors);
  }

  Future<void> setSensorStatus(String id, String status) async {
    final index = _sensors.indexWhere((s) => s['id'] == id);
    if (index == -1) return;
    _sensors[index] = {..._sensors[index], 'status': status};
    if (status == 'Warning' && _autoShutoff) {
      _valveOpen = false;
    }
    notifyListeners();
    if (_offlineBackup) {
      await _storage.saveSensors(_sensors);
    }
  }

  List<LeakReport> get filteredReports {
    if (_statusFilter == null) return List.unmodifiable(_reports);
    return List.unmodifiable(
      _reports.where((report) => report.status == _statusFilter),
    );
  }

  int get openCount =>
      _reports.where((report) => report.status == LeakStatus.open).length;

  int get inProgressCount =>
      _reports.where((report) => report.status == LeakStatus.inProgress).length;

  int get resolvedCount =>
      _reports.where((report) => report.status == LeakStatus.resolved).length;

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    try {
      final loaded = await _storage.loadReports();
      _reports
        ..clear()
        ..addAll(loaded.isEmpty ? _seedReports() : loaded);

      final savedSensors = await _storage.loadSensors();
      if (savedSensors != null) {
        _sensors
          ..clear()
          ..addAll(savedSensors);
      }

      final savedTheme = await _storage.loadThemeMode();
      if (savedTheme == 'light' || savedTheme == 'dark' || savedTheme == 'system') {
        _themeMode = savedTheme!;
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setFilter(LeakStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  Future<void> addReport({
    required String title,
    required String location,
    required String description,
    required LeakSeverity severity,
  }) async {
    final report = LeakReport(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      location: location.trim(),
      description: description.trim(),
      severity: severity,
      status: LeakStatus.open,
      createdAt: DateTime.now(),
    );
    _reports.insert(0, report);
    notifyListeners();
    await _storage.saveReports(_reports);
  }

  Future<void> updateStatus(String id, LeakStatus status) async {
    final index = _reports.indexWhere((report) => report.id == id);
    if (index == -1) return;
    _reports[index] = _reports[index].copyWith(status: status);
    notifyListeners();
    await _storage.saveReports(_reports);
  }

  List<LeakReport> _seedReports() => [
        LeakReport(
          id: 'seed-1',
          title: 'Kitchen sink pipe drip',
          location: 'Building A - Floor 1',
          description: 'Steady slow drip beneath the sink trap.',
          severity: LeakSeverity.medium,
          status: LeakStatus.open,
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        LeakReport(
          id: 'seed-2',
          title: 'Garden hose valve seepage',
          location: 'Courtyard - East wall',
          description: 'Valve does not seal completely after closing.',
          severity: LeakSeverity.low,
          status: LeakStatus.inProgress,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
      ];
}
