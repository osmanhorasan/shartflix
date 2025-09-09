import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register(Map<String, dynamic> registerRequest);
  Future<UserEntity> getUser();
}
