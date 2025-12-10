import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magicslides_app/core/theme/theme_provider.dart';

class ThemeToggle extends ConsumerWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final themeNotifier = ref.read(themeModeProvider.notifier);

    IconData icon;
    String tooltip;

    switch (themeMode) {
      case ThemeMode.light:
        icon = Icons.dark_mode;
        tooltip = 'Switch to Dark Mode';
        break;
      case ThemeMode.dark:
        icon = Icons.light_mode;
        tooltip = 'Switch to Light Mode';
        break;
      case ThemeMode.system:
        icon = Icons.brightness_auto;
        tooltip = 'Using System Theme';
        break;
    }

    return IconButton(
      icon: Icon(icon),
      tooltip: tooltip,
      onPressed: () => themeNotifier.toggleTheme(),
    );
  }
}