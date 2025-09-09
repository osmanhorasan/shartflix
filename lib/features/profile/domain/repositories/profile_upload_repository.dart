import 'dart:io';

abstract class ProfileUploadRepository {
  Future<String> uploadProfileImage(File imageFile);
}