import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:shartflix/shared/ui/button_ui/button_custom.dart';
import 'package:shartflix/shared/widgets/sprite_icon.dart';

class SocialAuthWidget extends StatefulWidget {
  const SocialAuthWidget({super.key});

  @override
  State<SocialAuthWidget> createState() => _SocialAuthWidgetState();
}

class _SocialAuthWidgetState extends State<SocialAuthWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 65,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        // Google Button
        Expanded(child: ButtonCustom(
          height: 65,
          type: ElevatedButtonType.outlined,
          onPressed: () {},
          child: SpriteIcon(
            spritePath: AssetConstants.socialIconSprite,
            iconIndex: AssetConstants.googleIconIndex,
            spacing: 24,
          ),
        ),),

        SizedBox(width: DimensionConstants.paddingM),
        Expanded(child: ButtonCustom(
          height: 65,
          type: ElevatedButtonType.outlined,
          onPressed: () {},
          child: SpriteIcon(
            spritePath: AssetConstants.socialIconSprite,
            iconIndex: AssetConstants.appleIconIndex,
            spacing: 24,
          ),
        ),),
        SizedBox(width: DimensionConstants.paddingM),
        Expanded(child: ButtonCustom(          
          height: 65,
          type: ElevatedButtonType.outlined,
          onPressed: () {},
          child: SpriteIcon(
            spritePath: AssetConstants.socialIconSprite,
            iconIndex: AssetConstants.facebookIconIndex,
            spacing: 25,
          ),
        ),),
        ],
      ),
    );
  }
}
