import 'package:flutter/foundation.dart';

import '../models/leak_report.dart';
import '../services/leak_storage_service.dart';

class LeakController extends ChangeNotifier {
  LeakController({LeakStorageService? storage})
      : _storage = storage ?? LeakStorageService();

  final LeakStorageService _storage;

  final List<LeakReport> _reports = [];
  bool _isLoading = false;
  LeakStatus? _statusFilter;

  List<LeakReport> get reports => List.unmodifiable(_reports);
  bool get isLoading => _isLoading;
  LeakStatus? get statusFilter => _statusFilter;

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
