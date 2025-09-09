import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/core/theme/app_text_styles.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';

class FavoriteMovieCardWidget extends StatefulWidget {
  const FavoriteMovieCardWidget({super.key, required this.movie});
  final Map<String, dynamic> movie;
  @override
  State<FavoriteMovieCardWidget> createState() =>
      _FavoriteMovieCardWidgetState();
}

class _FavoriteMovieCardWidgetState extends State<FavoriteMovieCardWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           ClipRRect(
              borderRadius: BorderRadius.circular(DimensionConstants.radiusS),
              child: Image.network(widget.movie['Poster'], fit: BoxFit.cover , width: 169, height: 196,),
            ),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: DimensionConstants.paddingM),
                ResponsiveText(
                  widget.movie['Title'],
                  style: AppTextStyles.h6,
                  maxLines: 1,
                ),
                SizedBox(height: DimensionConstants.paddingXS),
                ResponsiveText(
                  widget.movie['Country'],
                  maxLines: 1,
                  style: AppTextStyles.body2.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
