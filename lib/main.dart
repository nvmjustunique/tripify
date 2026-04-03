import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'views/main_screen.dart';
import 'views/auth/login_screen.dart';
import 'providers/app_providers.dart';
import 'providers/theme_provider.dart';
import 'util/http_user_agent.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  applyTripifyHttpUserAgent();
  runApp(const ProviderScope(child: TripifyApp()));
}

class TripifyApp extends ConsumerWidget {
  const TripifyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(isLoggedInProvider);
    final isDarkMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'Tripify Mumbai',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: isLoggedIn ? const MainScreen() : const LoginScreen(),
    );
  }
}
