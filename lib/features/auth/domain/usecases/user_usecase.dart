import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class UserUsecase {
  final AuthRepository repository;

  UserUsecase(this.repository);

  Future<UserEntity> call() async {
    return await repository.getUser();
  }
}
