import 'package:flutter/material.dart';

import '../models/user.dart';

class AuthState extends ChangeNotifier {
  User? _currentUser;
  User? get currentUser => _currentUser;

  bool get isAuthenticated => _currentUser != null;

  final Map<String, String> _credentials = {
    'admin@lms.com': '123456',
  };

  final Map<String, User> _users = {
    'admin@lms.com': User(id: '1', name: 'Admin', email: 'admin@lms.com'),
  };

  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (_credentials[email] == password) {
      _currentUser = _users[email];
      notifyListeners();
      return null;
    }
    return 'Invalid email or password';
  }

  Future<String?> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (_credentials.containsKey(email)) {
      return 'Email already exists';
    }
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _credentials[email] = password;
    final user = User(id: id, name: name, email: email);
    _users[email] = user;
    _currentUser = user;
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
