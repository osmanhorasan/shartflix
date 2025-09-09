import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/config/routes/routes.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_colors.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/features/profile/presentation/providers/providers.dart';
import 'package:shartflix/features/profile/presentation/providers/profile_viewmodel.dart';
import 'package:shartflix/features/auth/presentation/providers/providers.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/layout_screen.dart';
import 'package:shartflix/shared/widgets/upload_button_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';
import 'package:shartflix/shared/widgets/language_switcher_widget.dart';

class UploadPhotoScreen extends ConsumerStatefulWidget {
  const UploadPhotoScreen({super.key});

  @override
  ConsumerState<UploadPhotoScreen> createState() => _UploadPhotoScreenState();
}

class _UploadPhotoScreenState extends ConsumerState<UploadPhotoScreen> {
  Uint8List? _selectedImageBytes;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();
    // Ekran açıldığında upload state'i sıfırla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.invalidate(uploadViewModelProvider);
    });
  }

  void _onImageSelected(Uint8List imageBytes, File? imageFile) {
    setState(() {
      _selectedImageBytes = imageBytes;
      _selectedImage = imageFile;
    });
  }

  void _onImageRemoved() {
    setState(() {
      _selectedImageBytes = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final uploadState = ref.watch(uploadViewModelProvider);
    
    // Upload hatalarını dinle
    ref.listen<UploadState>(uploadViewModelProvider, (previous, next) {
      if (next.error != null && previous?.error != next.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });
    
    return LayoutScreen(
      showBottomNavigationBar: true,
      showAppBar: true,
      title: LocalizationHelper.getUploadPhoto(context),
      actions: [
        const LanguageToggleButton(),
      ],
      child: (authState, authViewModel) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: DimensionConstants.w(context, 0.4),
              ),
              child: Column(
                children: [
                  SizedBox(height: DimensionConstants.paddingXXL),
                  Image.asset(
                    AssetConstants.uploadPhotoIcon,
                    fit: BoxFit.contain,
                    width: 32,
                    height: 40,
                  ),
                  SizedBox(height: DimensionConstants.paddingL),
                  LocalizedResponsiveText(LocalizationHelper.getUploadPhoto, style: AppTextStyles.h3),
                  SizedBox(height: DimensionConstants.paddingM),
                  LocalizedResponsiveText(
                    LocalizationHelper.getUploadPhotoDescription,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.subtitle2.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: DimensionConstants.paddingXL),
                  UploadButtonWidget(
                    onImageSelected: _onImageSelected,
                    onImageRemoved: _onImageRemoved,
                    buttonSize: 176.0,
                    buttonType: ElevatedButtonType.custom,
                    spritePath: AssetConstants.iconSprite,
                    iconIndex: AssetConstants.plusIconIndex,
                    photoUrl:
                        authState.user?.data?.photoUrl, // ✅ buradan gönder
                  ),
                ],
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(height: DimensionConstants.paddingXL),
                ButtonCustom(
                  isDisabled: _selectedImageBytes == null || uploadState.isLoading,
                  onPressed: (_selectedImageBytes != null && !uploadState.isLoading)
                      ? () async {
                          // Resim seçildiğinde devam et butonu aktif olur
                          if (_selectedImage != null) {
                            // Upload işlemini başlat
                            await ref
                                .read(uploadViewModelProvider.notifier)
                                .uploadProfileImage(_selectedImage!);
                            
                            // Upload başarılı olduğunda auth state'i güncelle
                            final uploadState = ref.read(uploadViewModelProvider);
                            if (uploadState.photoUrl != null) {
                              ref
                                  .read(authViewModelProvider.notifier)
                                  .updateUserPhotoUrl(uploadState.photoUrl!);
                              
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: LocalizedResponsiveText(LocalizationHelper.getImageSelectedSuccessfully),
                                  backgroundColor: AppColors.success,
                                ),
                              );

                              NavigationHelper.navigateToProfile(context);
                            }
                          }
                        }
                      : () {},
                  child: uploadState.isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : LocalizedResponsiveText(LocalizationHelper.getContinue),
                ),
                SizedBox(height: DimensionConstants.paddingXS),
                ButtonCustom(
                  type: ElevatedButtonType.text,
                  onPressed: () {
                    NavigationHelper.navigateToHome(context);
                  },
                  child: LocalizedResponsiveText(LocalizationHelper.getSkip),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
