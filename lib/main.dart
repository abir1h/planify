import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/theme_provider.dart';
import 'core/routes/app_router.dart';
import 'core/constants/app_constants.dart';
import 'core/config/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await App.getCurrentSession();
  
  runApp(
    const ProviderScope(
      child: PlanifyApp(),
    ),
  );
}

class PlanifyApp extends ConsumerWidget {
  const PlanifyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final themeNotifier = ref.read(themeProvider.notifier);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeNotifier.getThemeMode(),
      routerConfig: appRouter,
    );
  }
}
