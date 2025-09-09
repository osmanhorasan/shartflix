import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/features/profile/domain/repositories/profile_upload_repository.dart';

/// --- STATE ---
class UploadState {
  final bool isLoading;
  final String? photoUrl;
  final String? error;

  const UploadState({
    this.isLoading = false,
    this.photoUrl,
    this.error,
  });

  UploadState copyWith({
    bool? isLoading,
    String? photoUrl,
    String? error,
  }) {
    return UploadState(
      isLoading: isLoading ?? this.isLoading,
      photoUrl: photoUrl ?? this.photoUrl,
      error: error,
    );
  }
}

/// --- VIEWMODEL ---
class UploadViewModel extends StateNotifier<UploadState> {
  final ProfileUploadRepository repository;

  UploadViewModel(this.repository) : super(const UploadState());

  Future<void> uploadProfileImage(File imageFile) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final url = await repository.uploadProfileImage(imageFile);

      state = state.copyWith(
        isLoading: false,
        photoUrl: url,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}


