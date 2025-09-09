import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  AuthRepositoryImpl(this.remote);

  @override
  Future<UserEntity> login(String email, String password) async {
    final response = await remote.login(email, password);
    return UserEntity(response: response.response, data: response.data);
  }

  @override
  Future<UserEntity> register(Map<String, dynamic> userData) async {
    final response = await remote.register(userData);
    return UserEntity(response: response.response, data: response.data);
  }

  @override
  Future<UserEntity> getUser() async {
    final response = await remote.getUser();
    return UserEntity(response: response.response, data: response.data);
  }
}
