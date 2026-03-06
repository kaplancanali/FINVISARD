import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/l10n/app_strings.dart';
import 'package:fnvisor_app/providers/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<AuthProvider>().loadToken();
      if (!mounted) return;
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;
      final loggedIn = context.read<AuthProvider>().isLoggedIn;
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(loggedIn ? '/home' : '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.analytics_outlined, size: 80, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 24),
            Text(AppStrings.appName(context), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(AppStrings.tagline(context), style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
