import 'package:flutter/material.dart';
import 'package:fnvisor_app/l10n/app_strings.dart';
import 'package:fnvisor_app/widgets/disclaimer_banner.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.education(context))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DisclaimerBanner(),
          const SizedBox(height: 24),
          Text(AppStrings.microLessons(context), style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          _LessonTile(
            title: AppStrings.lessonWhatIsSpeculation(context),
            subtitle: AppStrings.lessonWhatIsSpeculationSub(context),
            icon: Icons.help_outline,
          ),
          _LessonTile(
            title: AppStrings.lessonHowToReadScore(context),
            subtitle: AppStrings.lessonHowToReadScoreSub(context),
            icon: Icons.bar_chart,
          ),
          const SizedBox(height: 24),
          LinearProgressIndicator(
            value: 0.2,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          const SizedBox(height: 8),
          Text(AppStrings.completedPercent(context, 20), style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _LessonTile extends StatelessWidget {
  const _LessonTile({required this.title, required this.subtitle, required this.icon});

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        isThreeLine: true,
        onTap: () {},
      ),
    );
  }
}
