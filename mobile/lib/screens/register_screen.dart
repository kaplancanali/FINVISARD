import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/l10n/app_strings.dart';
import 'package:fnvisor_app/providers/auth_provider.dart';
import 'package:fnvisor_app/providers/locale_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key, this.onRegistered});

  final VoidCallback? onRegistered;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _error;
  bool _loading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;
    if (email.isEmpty) return;
    if (password.length < 6) {
      setState(() => _error = AppStrings.errorPasswordTooShort(context));
      return;
    }
    if (password != confirm) {
      setState(() => _error = AppStrings.errorPasswordsDontMatch(context));
      return;
    }
    setState(() {
      _error = null;
      _loading = true;
    });
    final auth = context.read<AuthProvider>();
    final err = await auth.register(email, password);
    if (!mounted) return;
    setState(() => _loading = false);
    if (err != null) {
      setState(() => _error = err == 'Email already registered'
          ? AppStrings.errorEmailExists(context)
          : err == 'CONNECTION_ERROR'
              ? AppStrings.errorConnection(context)
              : err);
      return;
    }
    (widget.onRegistered ?? () => Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false))();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.createAccount(context)),
        actions: [const _LanguageButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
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
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _confirmController,
              decoration: InputDecoration(
                labelText: AppStrings.confirmPassword(context),
                border: const OutlineInputBorder(),
              ),
              obscureText: true,
              onSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(AppStrings.register(context)),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.of(context).pushReplacementNamed('/login'),
              child: Text(AppStrings.alreadyHaveAccount(context)),
            ),
          ],
        ),
      ),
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
