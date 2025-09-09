import 'package:dio/dio.dart';
import 'package:shartflix/core/network/dio_client.dart';
import 'package:shartflix/features/auth/data/model/user_response_model.dart';
import '../../../../core/constants/app_constants.dart';

class AuthRemoteDataSource {
  final DioClient dioClient;
  AuthRemoteDataSource(this.dioClient);

  Future<UserResponseModel> login(String email, String password) async {
    final Response response = await dioClient.dio.post(
      AppConstants.login,
      data: {'email': email, 'password': password},
    );
    final dynamic body = response.data;
    final Map<String, dynamic> safeJson =
        body is Map<String, dynamic> ? body : <String, dynamic>{};
    return UserResponseModel.fromJson(safeJson);
  }

  Future<UserResponseModel> register(Map<String, dynamic> userData) async {
    final Response response = await dioClient.dio.post(
      AppConstants.register,
      data: userData,
    );
    final dynamic body = response.data;
    final Map<String, dynamic> safeJson =
        body is Map<String, dynamic> ? body : <String, dynamic>{};
    return UserResponseModel.fromJson(safeJson);
  }

  Future<UserResponseModel> getUser() async {
    final Response response = await dioClient.dio.get(AppConstants.profile);
    final dynamic body = response.data;
    final Map<String, dynamic> safeJson =
        body is Map<String, dynamic> ? body : <String, dynamic>{};
    return UserResponseModel.fromJson(safeJson);
  }
}
