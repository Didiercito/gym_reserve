import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../../features/auth/domain/use-cases/login_usecase.dart';
import '../../features/auth/domain/use-cases/register_usecase.dart';

enum AuthStatus { uninitialized, authenticated, unauthenticated }

class AppState with ChangeNotifier {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AppState({required this.loginUseCase, required this.registerUseCase}) {
    _loadToken();
  }

  AuthStatus _status = AuthStatus.uninitialized;
  UserEntity? _user;
  String? _token;

  bool _isLoading = false;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserEntity? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('authToken');

    if (_token != null) {
      _user = UserEntity(id: '1', name: 'Usuario', email: 'cargado@local.com');
      _status = AuthStatus.authenticated;
    } else {
      _status = AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final userEntity = await loginUseCase(email, password);

      _user = userEntity;
      _status = AuthStatus.authenticated;
      _isLoading = false;
      notifyListeners();
      return true;

    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _status = AuthStatus.unauthenticated;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final userEntity = await registerUseCase(name, email, password);

      _user = userEntity;
      _status = AuthStatus.authenticated;
      _isLoading = false;
      notifyListeners();
      return true;

    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _status = AuthStatus.unauthenticated;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _user = null;
    _token = null;
    _status = AuthStatus.unauthenticated;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('authToken');

    notifyListeners();
  }
}