import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shartflix/core/providers/language_provider.dart';
import 'package:shartflix/shared/widgets/responsive_text_widget.dart';

class LanguageSwitcherWidget extends ConsumerWidget {
  const LanguageSwitcherWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageNotifier = ref.read(languageProvider.notifier);
    final currentLocale = ref.watch(languageProvider);
    
    return PopupMenuButton<String>(
      icon: Icon(
        Icons.language,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      onSelected: (String languageCode) {
        final newLocale = Locale(languageCode, '');
        languageNotifier.setLanguage(newLocale);
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'tr',
          child: Row(
            children: [
              Text('🇹🇷'),
              const SizedBox(width: 8),
              LocalizedResponsiveText(
                (context) => 'Türkçe',
                style: TextStyle(
                  color: currentLocale.languageCode == 'tr' 
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurface,
                  fontWeight: currentLocale.languageCode == 'tr' 
                      ? FontWeight.bold 
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'en',
          child: Row(
            children: [
              Text('🇺🇸'),
              const SizedBox(width: 8),
              LocalizedResponsiveText(
                (context) => 'English',
                style: TextStyle(
                  color: currentLocale.languageCode == 'en' 
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurface,
                  fontWeight: currentLocale.languageCode == 'en' 
                      ? FontWeight.bold 
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class LanguageToggleButton extends ConsumerWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final languageNotifier = ref.read(languageProvider.notifier);
    
    return IconButton(
      icon: Icon(
        Icons.language,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      onPressed: () {
        languageNotifier.toggleLanguage();
      },
      tooltip: 'Toggle Language',
    );
  }
}
