import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_config.dart';
import 'core/config/hive_config.dart';
import 'core/config/supabase_config.dart';
import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize configurations
  await AppConfig.init();
  await HiveConfig.init();
  await SupabaseConfig.init();

  runApp(
    const ProviderScope(
      child: FlowSpendApp(),
    ),
  );
}

class FlowSpendApp extends StatelessWidget {
  const FlowSpendApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FlowSpend',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.danger,
        ),
      ),
      routerConfig: AppRouter.router,
    );
  }
}
