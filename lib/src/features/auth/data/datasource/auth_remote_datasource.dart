import 'dart:convert';
import '../../../../core/error/exception.dart';
import '../../../../core/network/http_client.dart';
import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> register(String name, String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final HttpClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    final body = {
      'email': email,
      'password': password,
    };
    final response = await client.post('auth/login', body: body);

    if (response.statusCode == 200) {
      final jsonBody = json.decode(response.body);
      return AuthResponseModel.fromJson(jsonBody);
    } else {
      final errorMessage = json.decode(response.body)['message'] ?? 'Error desconocido';
      throw ServerException(errorMessage);
    }
  }

  @override
  Future<AuthResponseModel> register(String name, String email, String password) async {
    final body = {
      'name': name,
      'email': email,
      'password': password,
    };
    final response = await client.post('auth/register', body: body);

    if (response.statusCode == 201) {
      final jsonBody = json.decode(response.body);
      return AuthResponseModel.fromJson(jsonBody);
    } else {
      final errorMessage = json.decode(response.body)['message'] ?? 'Error desconocido';
      throw ServerException(errorMessage);
    }
  }
}