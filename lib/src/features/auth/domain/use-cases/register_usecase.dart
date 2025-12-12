import '../entities/user_entity.dart';
import '../repository/auth_repository.dart';


class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<UserEntity> call(String name, String email, String password) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      throw Exception('Todos los campos son requeridos.');
    }
    return await repository.register(name, email, password);
  }
}

