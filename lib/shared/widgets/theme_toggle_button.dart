import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/theme_provider.dart';

class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    IconData icon;
    String tooltip;
    
    switch (themeMode) {
      case ThemeModeType.light:
        icon = Icons.light_mode;
        tooltip = 'Light Mode';
        break;
      case ThemeModeType.dark:
        icon = Icons.dark_mode;
        tooltip = 'Dark Mode';
        break;
      case ThemeModeType.system:
        icon = Icons.brightness_auto;
        tooltip = 'System Mode';
        break;
    }

    return PopupMenuButton<ThemeModeType>(
      icon: Icon(icon),
      tooltip: tooltip,
      onSelected: (ThemeModeType mode) {
        themeNotifier.setTheme(mode);
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: ThemeModeType.light,
          child: Row(
            children: [
              Icon(Icons.light_mode, size: 20),
              SizedBox(width: 8),
              Text('Light'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: ThemeModeType.dark,
          child: Row(
            children: [
              Icon(Icons.dark_mode, size: 20),
              SizedBox(width: 8),
              Text('Dark'),
            ],
          ),
        ),
        const PopupMenuItem(
          value: ThemeModeType.system,
          child: Row(
            children: [
              Icon(Icons.brightness_auto, size: 20),
              SizedBox(width: 8),
              Text('System'),
            ],
          ),
        ),
      ],
    );
  }
}
