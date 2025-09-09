import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/core/providers/theme_provider.dart';
import 'package:shartflix/core/constants/dimension_constants.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return IconButton(
      onPressed: () => themeNotifier.toggleTheme(),
      icon: Icon(
        themeMode == ThemeMode.dark 
            ? Icons.light_mode 
            : Icons.dark_mode,
        size: DimensionConstants.iconSizeM,
      ),
      tooltip: themeMode == ThemeMode.dark 
          ? 'Light Mode' 
          : 'Dark Mode',
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.surface.withValues(alpha: 0.1),
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DimensionConstants.radiusM),
        ),
        padding: EdgeInsets.all(DimensionConstants.paddingS),
      ),
    );
  }
}
