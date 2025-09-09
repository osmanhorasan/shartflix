
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<UserEntity> call(Map<String, dynamic> registerRequest) {
    return repository.register(registerRequest);
  }
}
