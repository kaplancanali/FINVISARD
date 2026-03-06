import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fnvisor_app/l10n/app_strings.dart';
import 'package:fnvisor_app/providers/locale_provider.dart';
import 'package:fnvisor_app/providers/auth_provider.dart';
import 'package:fnvisor_app/services/api_service.dart';
import 'package:fnvisor_app/widgets/disclaimer_banner.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Map<String, dynamic>? _score;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadScore());
  }

  Future<void> _loadScore() async {
    final api = context.read<ApiService>();
    setState(() => _loading = true);
    final data = await api.getSpeculationScore('AAPL');
    if (mounted) {
      setState(() {
        _score = data;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.dashboard(context)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: AppStrings.logOut(context),
            onPressed: () async {
              final auth = context.read<AuthProvider>();
              final navigator = Navigator.of(context);
              await auth.logout();
              if (!mounted) return;
              navigator.pushNamedAndRemoveUntil('/login', (r) => false);
            },
          ),
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: AppStrings.language(context),
            onPressed: () {
              final provider = context.read<LocaleProvider>();
              showModalBottomSheet<void>(
                context: context,
                builder: (ctx) => SafeArea(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: Text(AppStrings.language(context)),
                      ),
                      ListTile(
                        title: Text(AppStrings.turkish(context)),
                        onTap: () {
                          provider.setLocale(const Locale('tr'));
                          Navigator.pop(ctx);
                        },
                      ),
                      ListTile(
                        title: Text(AppStrings.english(context)),
                        onTap: () {
                          provider.setLocale(const Locale('en'));
                          Navigator.pop(ctx);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DisclaimerBanner(),
          const SizedBox(height: 24),
          Text(AppStrings.speculationScore(context), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          if (_loading)
            const Center(child: Padding(padding: EdgeInsets.all(24), child: CircularProgressIndicator()))
          else if (_score != null)
            _ScoreCard(data: _score!, context: context),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.school_outlined),
            title: Text(AppStrings.education(context)),
            subtitle: Text(AppStrings.educationSubtitle(context)),
            onTap: () => Navigator.of(context).pushNamed('/education'),
          ),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.data, required this.context});
  final Map<String, dynamic> data;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    final score = data['score'] as int? ?? 0;
    final levelKey = data['level'] as String? ?? 'medium';
    final levelStr = levelKey == 'high'
        ? AppStrings.levelHigh(this.context)
        : levelKey == 'low'
            ? AppStrings.levelLow(this.context)
            : AppStrings.levelMedium(this.context);
    final contributors = data['contributors'] as List<dynamic>? ?? [];
    final color = score >= 70 ? Colors.orange : score >= 40 ? Colors.amber : Colors.green;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(data['symbol'] ?? '—', style: Theme.of(context).textTheme.titleMedium),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                  child: Text('$score/100 · $levelStr', style: TextStyle(fontWeight: FontWeight.w600, color: color)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(AppStrings.contributors(context), style: Theme.of(context).textTheme.labelLarge),
            ...contributors.map<Widget>((c) {
              final m = c as Map<String, dynamic>;
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('• ${m['name']}: +${m['contribution']}'),
              );
            }),
          ],
        ),
      ),
    );
  }
}
