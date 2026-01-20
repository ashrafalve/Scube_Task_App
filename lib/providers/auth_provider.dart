import 'dart:async';
import 'package:flutter/material.dart';
import '../services/mock_data_service.dart';

/// Provider for managing authentication state
class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _error;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Performs login with username and password
  Future<bool> login(String username, String password) async {
    _setLoading(true);
    _error = null;
    
    try {
      final isValid = await MockDataService.validateLogin(username, password);
      
      if (isValid) {
        _isLoggedIn = true;
        notifyListeners();
        return true;
      } else {
        _error = 'Invalid credentials';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Login failed: ${e.toString()}';
      notifyListeners();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Performs logout
  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  /// Clears any existing error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}