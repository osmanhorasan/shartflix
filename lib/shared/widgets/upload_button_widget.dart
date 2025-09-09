import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/features/profile/presentation/providers/providers.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';
import 'package:shartflix/core/localization/localization_helper.dart';

class UploadButtonWidget extends ConsumerStatefulWidget {
  const UploadButtonWidget({
    super.key,
    this.onImageRemoved,
    this.buttonSize = 176.0,
    this.imageSize = 160.0,
    this.borderRadius = DimensionConstants.radiusXXL,
    this.buttonType = ElevatedButtonType.custom,
    this.initialImage,
    this.photoUrl,
    this.maxWidth = 800,
    this.maxHeight = 800,
    this.imageQuality = 80,
    this.imageSource = ImageSource.gallery,
    this.showRemoveButton = true,
    this.removeButtonText = "Kaldır",
    this.iconIndex = AssetConstants.plusIconIndex,
    this.spritePath = AssetConstants.iconSprite,
    this.onImageSelected,
  });

  final VoidCallback? onImageRemoved;
  final double buttonSize;
  final double imageSize;
  final double borderRadius;
  final ElevatedButtonType buttonType;
  final Uint8List? initialImage;
  final String? photoUrl; // ✅ backend’den gelen foto
  final int maxWidth;
  final int maxHeight;
  final int imageQuality;
  final ImageSource imageSource;
  final bool showRemoveButton;
  final String removeButtonText;
  final int iconIndex;
  final String spritePath;
  final void Function(Uint8List imageBytes, File? imageFile)? onImageSelected;

  @override
  ConsumerState<UploadButtonWidget> createState() => _UploadButtonWidgetState();
}

class _UploadButtonWidgetState extends ConsumerState<UploadButtonWidget> {
  File? _selectedImage;
  Uint8List? _selectedImageBytes;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _selectedImageBytes = widget.initialImage;
  }

  @override
  void didUpdateWidget(UploadButtonWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Eğer photoUrl değiştiyse (yeni kullanıcı girişi) state'i temizle
    if (oldWidget.photoUrl != widget.photoUrl) {
      setState(() {
        _selectedImageBytes = null;
        _selectedImage = null;
      });
    }
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: widget.imageSource,
        maxWidth: widget.maxWidth.toDouble(),
        maxHeight: widget.maxHeight.toDouble(),
        imageQuality: widget.imageQuality,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        setState(() {
          _selectedImageBytes = bytes;
          if (!kIsWeb) {
            _selectedImage = File(image.path);
          }
        });
        widget.onImageSelected?.call(_selectedImageBytes!, _selectedImage);
        // ✅ Backend’e yükleme isteği gönder
        
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: LocalizedResponsiveText((context) => LocalizationHelper.getImageSelectionError(context, e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _removeImage() {
    setState(() {
      _selectedImageBytes = null;
      _selectedImage = null;
    });

    widget.onImageRemoved?.call();
  }

  Widget _buildImageWidget() {
    final uploadState = ref.watch(uploadViewModelProvider);

    // ✅ Eğer yükleme sürüyorsa progress göster
    if (uploadState.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    // Eğer kullanıcı yeni foto seçtiyse onu göster
    if (_selectedImageBytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: kIsWeb
            ? Image.memory(
                _selectedImageBytes!,
                width: widget.imageSize,
                height: widget.imageSize,
                fit: BoxFit.cover,
              )
            : Image.file(
                _selectedImage!,
                width: widget.imageSize,
                height: widget.imageSize,
                fit: BoxFit.cover,
              ),
      );
    }

    // Eğer backend’den gelen fotoğraf varsa (state’den)
    if (uploadState.photoUrl != null && uploadState.photoUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Image.network(
          uploadState.photoUrl!,
          width: widget.imageSize,
          height: widget.imageSize,
          fit: BoxFit.cover,
        ),
      );
    }

    // Parametreyle gelen fotoğraf varsa (initial)
    if (widget.photoUrl != null && widget.photoUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Image.network(
          widget.photoUrl!,
          width: widget.imageSize,
          height: widget.imageSize,
          fit: BoxFit.cover,
        ),
      );
    }

    // Hiç foto yoksa ikon göster
    return SpriteIcon(
      spritePath: widget.spritePath,
      iconIndex: widget.iconIndex,
      spacing: 20,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Ana yükleme butonu
        ButtonCustom(
          padding: EdgeInsets.zero,
          borderRadius: widget.borderRadius,
          border: Border.all(
            color:
                _selectedImageBytes == null &&
                    (widget.photoUrl == null || widget.photoUrl!.isEmpty)
                ? Theme.of(context).colorScheme.outline
                : Colors.transparent,
            width: DimensionConstants.borderWidthS,
          ),
          height: widget.buttonSize,
          width: widget.buttonSize,
          type: widget.buttonType,
          isDashed:
              _selectedImageBytes == null &&
              (widget.photoUrl == null || widget.photoUrl!.isEmpty),
          onPressed: _pickImage,
          child: _buildImageWidget(),
        ),

        // Resim seçildiğinde kaldır butonu
        if ((_selectedImageBytes != null ||
                (widget.photoUrl != null && widget.photoUrl!.isNotEmpty)) &&
            widget.showRemoveButton) ...[
          SizedBox(height: DimensionConstants.paddingM),
          ButtonCustom(
            borderRadius: widget.borderRadius,
            padding: EdgeInsets.zero,
            type: ElevatedButtonType.custom,
            height: 42,
            width: 42,
            onPressed: _removeImage,
            child: SpriteIcon(
              spritePath: AssetConstants.iconSprite,
              iconIndex: AssetConstants.closeIconIndex,
              spacing: 20,
            ),
          ),
        ],
      ],
    );
  }
}
