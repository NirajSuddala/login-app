import 'package:flutter/foundation.dart';
import 'package:login_app/features/auth/data/auth_repoistory.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository _repo = AuthRepository();

  Map<String, dynamic>? _user;
  String? _error;
  bool _loading = false;

  Map<String, dynamic>? get user => _user;
  String? get error => _error;
  bool get isLoading => _loading;
  bool get isLoggedIn => _user != null;

  Future<void> login(String username, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _repo.loginWithUsernamePassword(username, password);
      _user = result['profile'];
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    _error = null;
    notifyListeners();
  }
}