import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/l10n/app_strings.dart';
import 'package:fnvisor_app/providers/locale_provider.dart';
import 'package:fnvisor_app/providers/auth_provider.dart';
import 'package:fnvisor_app/services/google_sign_in_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitEmailPassword() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) return;
    setState(() {
      _error = null;
      _loading = true;
    });
    final auth = context.read<AuthProvider>();
    final err = await auth.login(email, password);
    if (!mounted) return;
    setState(() => _loading = false);
    if (err != null) {
      setState(() => _error = err == 'CONNECTION_ERROR'
          ? AppStrings.errorConnection(context)
          : AppStrings.errorInvalidCredentials(context));
      return;
    }
    (widget.onLogin ?? () => Navigator.of(context).pushReplacementNamed('/home'))();
  }

  Future<void> _signInWithGoogle() async {
    setState(() {
      _error = null;
      _loading = true;
    });
    final idToken = await GoogleSignInService().signInAndGetIdToken();
    if (!mounted) return;
    if (idToken == null || idToken.isEmpty) {
      setState(() {
        _loading = false;
        _error = AppStrings.errorGoogleSignIn(context);
      });
      return;
    }
    final auth = context.read<AuthProvider>();
    final err = await auth.loginWithGoogle(idToken);
    if (!mounted) return;
    setState(() => _loading = false);
    if (err != null) {
      setState(() => _error = err == 'CONNECTION_ERROR'
          ? AppStrings.errorConnection(context)
          : AppStrings.errorGoogleSignIn(context));
      return;
    }
    (widget.onLogin ?? () => Navigator.of(context).pushReplacementNamed('/home'))();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.signIn(context)),
        actions: const [_LanguageButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Text(AppStrings.appName(context), style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            Text(AppStrings.language(context), style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            const _LanguageSegmented(),
            const SizedBox(height: 32),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: AppStrings.email(context),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: AppStrings.password(context),
                border: const OutlineInputBorder(),
              ),
              obscureText: true,
              onSubmitted: (_) => _submitEmailPassword(),
            ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _loading ? null : _submitEmailPassword,
              child: _loading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(AppStrings.signIn(context)),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _loading ? null : _signInWithGoogle,
              icon: const Icon(Icons.g_mobiledata, size: 24),
              label: Text(AppStrings.signInWithGoogle(context)),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.of(context).pushReplacementNamed('/register'),
              child: Text(AppStrings.noAccountYet(context)),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageSegmented extends StatelessWidget {
  const _LanguageSegmented();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();
    final isTr = provider.isTurkish;
    return SegmentedButton<bool>(
      segments: [
        ButtonSegment(value: true, label: Text(AppStrings.turkish(context))),
        ButtonSegment(value: false, label: Text(AppStrings.english(context))),
      ],
      selected: {isTr},
      onSelectionChanged: (selected) {
        final useTurkish = selected.first;
        provider.setLocale(useTurkish ? const Locale('tr') : const Locale('en'));
      },
    );
  }
}

class _LanguageButton extends StatelessWidget {
  const _LanguageButton();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LocaleProvider>();
    return PopupMenuButton<String>(
      icon: Icon(Icons.language, color: Theme.of(context).colorScheme.onSurface),
      tooltip: AppStrings.language(context),
      onSelected: (value) {
        provider.setLocale(value == 'tr' ? const Locale('tr') : const Locale('en'));
      },
      itemBuilder: (context) => [
        PopupMenuItem(value: 'tr', child: Text(AppStrings.turkish(context))),
        PopupMenuItem(value: 'en', child: Text(AppStrings.english(context))),
      ],
    );
  }
}
