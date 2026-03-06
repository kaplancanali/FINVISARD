import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/providers/locale_provider.dart';
import 'package:fnvisor_app/screens/splash_screen.dart';
import 'package:fnvisor_app/screens/home_screen.dart';
import 'package:fnvisor_app/screens/education_screen.dart';
import 'package:fnvisor_app/screens/login_screen.dart';
import 'package:fnvisor_app/screens/register_screen.dart';
import 'package:fnvisor_app/theme/app_theme.dart';

class FnvisorApp extends StatelessWidget {
  const FnvisorApp({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>().locale;
    return MaterialApp(
      title: 'FNVISOR',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      locale: locale,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => LoginScreen(
              onLogin: () => Navigator.of(context).pushReplacementNamed('/home'),
            ),
        '/register': (context) => RegisterScreen(
              onRegistered: () => Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false),
            ),
        '/home': (context) => const HomeScreen(),
        '/education': (context) => const EducationScreen(),
      },
    );
  }
}
