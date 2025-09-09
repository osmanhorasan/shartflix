import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/asset_constants.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/dimension_constants.dart';
import '../../../../shared/widgets/responsive_text_widget.dart';
import '../../../../core/localization/localization_helper.dart';

class MovieCardWidget extends StatefulWidget {
  final Map<String, dynamic> movie;

  const MovieCardWidget({Key? key, required this.movie}) : super(key: key);

  @override
  State<MovieCardWidget> createState() => _MovieCardWidgetState();
}

class _MovieCardWidgetState extends State<MovieCardWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Background Image
          Positioned.fill(child: _buildBackgroundImage(context)),

          
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.background,
                    spreadRadius: 100,
                    blurRadius: 100,
                    offset: const Offset(5, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(DimensionConstants.radiusS),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 1.0, sigmaY: 1.0),
                  child: SizedBox(height: 200),
                ),
              ),
            ),
          ),
          // Content with Blur Effect
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Image.asset(
                    AssetConstants.appLogo,
                    fit: BoxFit.contain,
                    width: DimensionConstants.iconSizeS,
                    height: DimensionConstants.iconSizeS,
                  ),
                ),
                title: ResponsiveText(widget.movie['Title'], style: AppTextStyles.h5),
                subtitle: _buildPlotText(context, 90, 2),
              ),
            ),
          ),

          // "Daha Fazlası" Button
          Positioned(
            top: 600,
            right: DimensionConstants.paddingL,
            child: ButtonCustom(
              height: 72,
              width: 52,
              type: ElevatedButtonType.custom,
              borderRadius: DimensionConstants.radiusXXL,
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.onSecondary.withValues(alpha: 0.2),
                width: DimensionConstants.borderWidthS,
              ),
              isDashed: false,
              isDisabled: false,
              onPressed: () {
                setState(() {
                  widget.movie['isFavorite'] = !widget.movie['isFavorite'];
                });
              },
              child: SpriteIcon(
                backgroundColor: widget.movie['isFavorite']
                    ? Theme.of(context).colorScheme.primary
                    : null,
                color: widget.movie['isFavorite']
                    ? Theme.of(context).colorScheme.onPrimary
                    : null,
                spritePath: AssetConstants.iconSprite,
                iconIndex: widget.movie['isFavorite']
                    ? AssetConstants.heartFillIconIndex
                    : AssetConstants.heartOutlineIconIndex,
                spacing: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlotText(BuildContext context, int maxCharacters, int maxLines) {
    final plotText = widget.movie['Plot'] ?? '';

    // Her zaman "Devamını Oku" butonunu göster (test için)
    if (_isExpanded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ResponsiveText(
            plotText,
            style: AppTextStyles.body2.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSecondary.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = false;
              });
            },
            child: LocalizedResponsiveText(
              LocalizationHelper.getReadLess,
              style: AppTextStyles.body2.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
        ],
      );
    }

    // Basit yaklaşım: 80 karakter kes ve "Devamını Oku" ekle
    final truncatedText = plotText.length > maxCharacters
        ? '${plotText.substring(0, maxCharacters)}...'
        : plotText;

    return RichText(
      text: TextSpan(
        style: AppTextStyles.body2Responsive(context).copyWith(
          color: Theme.of(
            context,
          ).colorScheme.onSecondary.withValues(alpha: 0.8),
        ),
        children: [
          TextSpan(text: truncatedText),
          if (plotText.length > maxCharacters)
            TextSpan(
              text: ' ' + LocalizationHelper.getReadMore(context),
              style: AppTextStyles.body2Responsive(context).copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  setState(() {
                    _isExpanded = true;
                  });
                },
            ),
        ],
      ),
      maxLines: maxLines,
      overflow: TextOverflow.visible,
    );
  }

  Widget _buildBackgroundImage(BuildContext context) {
    if (widget.movie['Poster'].isEmpty) {
      return Container(
        color: Theme.of(context).colorScheme.secondary,
        child: Center(
          child: Icon(
            Icons.movie,
            color: Theme.of(context).colorScheme.outlineVariant,
            size: DimensionConstants.iconSizeXXL,
          ),
        ),
      );
    }

    return Image.network(
      widget.movie['Poster'],
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Theme.of(context).colorScheme.secondary,
          child: Center(
            child: Icon(
              Icons.movie,
              color: Theme.of(context).colorScheme.outlineVariant,
              size: DimensionConstants.iconSizeXXL,
            ),
          ),
        );
      },
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: Theme.of(context).colorScheme.secondary,
          child: Center(
            child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
              strokeWidth: DimensionConstants.progressIndicatorStrokeWidth,
            ),
          ),
        );
      },
    );
  }
}
