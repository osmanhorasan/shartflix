import 'package:flutter/material.dart';
import 'package:shartflix/core/constants/constants.dart';
import 'package:dotted_border/dotted_border.dart';

enum ElevatedButtonType { outlined, elevated, text, custom }

class ButtonCustom extends StatefulWidget {
  const ButtonCustom({
    super.key,
    required this.onPressed,
    required this.child,
    this.height = 56,
    this.width = 1,
    this.isDisabled = false,
    this.isLoading = false,
    this.type = ElevatedButtonType.elevated,
    this.prefixIcon,
    this.suffixIcon,
    this.padding,
    this.borderRadius,
    this.border,
    this.isDashed = false,
    this.gradient,
  });

  @override
  State<ButtonCustom> createState() => _ButtonCustomState();

  final VoidCallback onPressed;
  final Widget child;
  final double height;
  final double width;
  final bool isDisabled;
  final bool isLoading;
  final ElevatedButtonType type;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final EdgeInsets? padding;
  final double? borderRadius;
  final Border? border;
  final bool isDashed;
  final Gradient? gradient;
}

class _ButtonCustomState extends State<ButtonCustom> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: DimensionConstants.w(context, 1),
      height: DimensionConstants.h(context, 1),
      padding: widget.padding,
      constraints: BoxConstraints(
        maxHeight: widget.height,
        maxWidth: widget.width != 1 ? widget.width : double.infinity,
      ),
      child: _buildButton(),
    );
  }

  Widget _buildButton() {
    switch (widget.type) {
      case ElevatedButtonType.elevated:
        if (widget.gradient != null) {
          return Container(
            decoration: BoxDecoration(
              gradient: widget.gradient,
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? DimensionConstants.radiusL,
              ),
            ),
            child: ElevatedButton(
              onPressed: widget.isDisabled || widget.isLoading
                  ? null
                  : widget.onPressed,
              style: ElevatedButton.styleFrom(
                padding: widget.padding ?? EdgeInsets.zero,
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? DimensionConstants.radiusL,
                  ),
                ),
              ),
              child: widget.isLoading
                  ? const CircularProgressIndicator()
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (widget.prefixIcon != null) widget.prefixIcon!,
                        SizedBox(width: DimensionConstants.paddingXS),
                        widget.child,
                        SizedBox(width: DimensionConstants.paddingXS),
                        if (widget.suffixIcon != null) widget.suffixIcon!,
                      ],
                    ),
            ),
          );
        } else {
          return ElevatedButton(
            onPressed: widget.isDisabled || widget.isLoading
                ? null
                : widget.onPressed,
            style: ElevatedButton.styleFrom(
              padding: widget.padding ?? EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? DimensionConstants.radiusL,
                ),
              ),
            ),

            child: widget.isLoading
                ? const CircularProgressIndicator()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (widget.prefixIcon != null) widget.prefixIcon!,
                      SizedBox(width: DimensionConstants.paddingXS),
                      widget.child,
                      SizedBox(width: DimensionConstants.paddingXS),
                      if (widget.suffixIcon != null) widget.suffixIcon!,
                    ],
                  ),
          );
        }
      case ElevatedButtonType.outlined:
        return OutlinedButton(
          onPressed: widget.isDisabled || widget.isLoading
              ? null
              : widget.onPressed,
          style: OutlinedButton.styleFrom(
            padding: widget.padding ?? EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? DimensionConstants.radiusL,
              ),
            ),
          ),
          child: widget.isLoading
              ? const CircularProgressIndicator()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (widget.prefixIcon != null) widget.prefixIcon!,
                    SizedBox(width: DimensionConstants.paddingXS),
                    widget.child,
                    SizedBox(width: DimensionConstants.paddingXS),
                    if (widget.suffixIcon != null) widget.suffixIcon!,
                  ],
                ),
        );
      case ElevatedButtonType.text:
        return TextButton(
          onPressed: widget.isDisabled || widget.isLoading
              ? null
              : widget.onPressed,
          style: TextButton.styleFrom(
            padding: widget.padding ?? EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? DimensionConstants.radiusL,
              ),
            ),
          ),
          child: widget.isLoading
              ? const CircularProgressIndicator()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (widget.prefixIcon != null) widget.prefixIcon!,
                    SizedBox(width: DimensionConstants.paddingXS),
                    widget.child,
                    SizedBox(width: DimensionConstants.paddingS),
                    if (widget.suffixIcon != null) widget.suffixIcon!,
                  ],
                ),
        );
      case ElevatedButtonType.custom:
        return Container(
          padding: widget.padding ?? EdgeInsets.zero,
          alignment: Alignment.center,
          width: widget.width,
          height: widget.height,
          child: InkWell(
            borderRadius: BorderRadius.circular(
              widget.borderRadius ?? DimensionConstants.radiusXXL,
            ),
            onTap: widget.onPressed,
            child: widget.isDashed
                ? DottedBorder(
                    options: CustomPathDottedBorderOptions(
                      padding: EdgeInsets.zero,
                      customPath: (size) => Path()
                        ..addRRect(
                          RRect.fromRectAndRadius(
                            Rect.fromLTWH(0, 0, size.width, size.height),
                            const Radius.circular(DimensionConstants.radiusXXL),
                          ),
                        ),
                      dashPattern: [8, 4],
                      strokeWidth: 2.5,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      width: widget.width,
                      height: widget.height,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          if (widget.prefixIcon != null) widget.prefixIcon!,
                          widget.prefixIcon != null
                              ? SizedBox(width: DimensionConstants.paddingS)
                              : SizedBox.shrink(),
                          widget.child,
                          widget.suffixIcon != null
                              ? SizedBox(width: DimensionConstants.paddingS)
                              : SizedBox.shrink(),

                          if (widget.suffixIcon != null) widget.suffixIcon!,
                        ],
                      ),
                    ),
                  )
                : Container(
                    padding: widget.padding ?? EdgeInsets.zero,
                    decoration: BoxDecoration(
                      border:
                          widget.border ??
                          Border.all(
                            color: Theme.of(context).colorScheme.onPrimary.withValues(alpha: 0.2),
                            width: DimensionConstants.borderWidthS,
                          ),
                      borderRadius: BorderRadius.circular(
                        widget.borderRadius ?? DimensionConstants.radiusL,
                      ),
                    ),
                    alignment: Alignment.center,
                    width: widget.width,
                    height: widget.height,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (widget.prefixIcon != null) widget.prefixIcon!,
                        widget.prefixIcon != null
                            ? SizedBox(width: DimensionConstants.paddingS)
                            : SizedBox.shrink(),
                        widget.child,
                        widget.suffixIcon != null
                            ? SizedBox(width: DimensionConstants.paddingS)
                            : SizedBox.shrink(),
                        if (widget.suffixIcon != null) widget.suffixIcon!,
                      ],
                    ),
                  ),
          ),
        );
    }
  }
}
