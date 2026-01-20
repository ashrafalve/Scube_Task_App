import 'package:flutter/material.dart';
import '../models/power_data_model.dart';
import '../services/mock_data_service.dart';

/// Provider for managing dashboard data state
class DashboardProvider extends ChangeNotifier {
  PowerDataModel? _powerData;
  List<DashboardGridItem> _gridItems = [];
  SystemInfoData? _systemInfo;
  List<StationStatusData> _stationStatuses = [];
  bool _isLoading = false;
  String? _error;

  PowerDataModel? get powerData => _powerData;
  List<DashboardGridItem> get gridItems => _gridItems;
  SystemInfoData? get systemInfo => _systemInfo;
  List<StationStatusData> get stationStatuses => _stationStatuses;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Fetches all dashboard data
  Future<void> fetchAllDashboardData() async {
    _setLoading(true);
    _error = null;
    
    try {
      await Future.wait([
        fetchPowerData(),
        fetchGridData(),
        fetchSystemInfo(),
        fetchStationStatuses(),
      ]);
    } catch (e) {
      _error = 'Failed to fetch dashboard data: ${e.toString()}';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  /// Fetches power comparison data
  Future<void> fetchPowerData() async {
    try {
      _powerData = await MockDataService.getPowerData();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch power data: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Fetches dashboard grid items
  Future<void> fetchGridData() async {
    try {
      _gridItems = await MockDataService.getDashboardGridData();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch grid data: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Fetches system information
  Future<void> fetchSystemInfo() async {
    try {
      _systemInfo = await MockDataService.getSystemInfoData();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch system info: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Fetches station status data
  Future<void> fetchStationStatuses() async {
    try {
      _stationStatuses = await MockDataService.getStationStatusData();
      notifyListeners();
    } catch (e) {
      _error = 'Failed to fetch station statuses: ${e.toString()}';
      notifyListeners();
    }
  }

  /// Refreshes all dashboard data
  Future<void> refreshData() async {
    await fetchAllDashboardData();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}