import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magicslides_app/app_routes.dart';
import 'package:magicslides_app/core/theme/app_theme.dart';
import 'package:magicslides_app/core/theme/theme_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://daignhyqrdebjywwyhzn.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImRhaWduaHlxcmRlYmp5d3d5aHpuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjUzMzM5NTAsImV4cCI6MjA4MDkwOTk1MH0.SkZYXGnXFZucuJL-wF0I_kOpT6kiIZbfTsDU28jEE4o',
  );
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      routerConfig: appRouter,
      title: 'Magic_Slides',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode, // 🎯 This makes it follow device theme!
      debugShowCheckedModeBanner: false,
    );
  }
}
