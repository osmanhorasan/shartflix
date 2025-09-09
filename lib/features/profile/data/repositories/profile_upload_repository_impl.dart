import 'dart:io';
import 'package:dio/dio.dart';
import 'package:shartflix/core/constants/app_constants.dart';
import 'package:shartflix/core/network/dio_client.dart';
import 'package:shartflix/features/profile/domain/repositories/profile_upload_repository.dart';

class ProfileUploadRepositoryImpl implements ProfileUploadRepository {
  final DioClient dioClient;

  // doğru constructor
  ProfileUploadRepositoryImpl(this.dioClient);

  @override
  Future<String> uploadProfileImage(File imageFile) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          imageFile.path,
          filename: 'profile_image.jpg',
        ),
      });

      final Response response = await dioClient.dio.post(
        AppConstants.upload, // burası muhtemelen 'uploadProfile' endpoint olacak
        data: formData,
      );

      if (response.statusCode == 200) {
        final data = response.data['data'];
        return data['photoUrl'] as String;
      } else {
        throw Exception('Fotoğraf yüklenemedi');
      }
    } catch (e) {
      throw Exception('Fotoğraf yüklenirken hata oluştu: $e');
    }
  }
}
