import '../../../../core/error/exception.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_remote_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';


class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final authResponse = await remoteDataSource.login(email, password);

      await _saveToken(authResponse.token);

      return authResponse.user;

    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    try {
      final authResponse = await remoteDataSource.register(name, email, password);

      await _saveToken(authResponse.token);

      return authResponse.user;

    } on ServerException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception('Error de conexión. Inténtalo de nuevo.');
    }
  }

  Future<void> _saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('authToken', token);
    } catch (e) {
      debugPrint("Error guardando token: $e");
    }
  }
}

