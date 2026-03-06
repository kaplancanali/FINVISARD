import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/app.dart';
import 'package:fnvisor_app/providers/locale_provider.dart';
import 'package:fnvisor_app/providers/auth_provider.dart';
import 'package:fnvisor_app/services/api_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<ApiService>(create: (_) => ApiService()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()..load()),
        ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(api: context.read<ApiService>())..loadToken(),
        ),
      ],
      child: const FnvisorApp(),
    ),
  );
}
