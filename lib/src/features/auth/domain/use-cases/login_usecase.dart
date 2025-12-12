import '../entities/user_entity.dart';
import '../repository/auth_repository.dart';


class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<UserEntity> call(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email y contraseña no pueden estar vacíos.');
    }
    return await repository.login(email, password);
  }
}

