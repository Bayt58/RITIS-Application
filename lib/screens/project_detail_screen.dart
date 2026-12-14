import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = (ModalRoute.of(context)?.settings.arguments as Project?) ?? projects.first;
    const steps = ['Design', 'Supply', 'Install', 'Test', 'Handover'];
    final done = (p.progress * steps.length).floor();
    return Scaffold(
      appBar: AppBar(),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 0, 18, 18), children: [
        Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
        Text('${p.client} · Ref ${p.ref}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        const SizedBox(height: 16),
        AppCard(child: Column(children: [
          Row(children: [const Text('Overall progress', style: TextStyle(fontSize: 13)), const Spacer(),
            Text('${(p.progress * 100).round()}%', style: const TextStyle(color: AppColors.primary))]),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: p.progress, color: AppColors.primary, backgroundColor: AppColors.border),
          const SizedBox(height: 14),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (var i = 0; i < steps.length; i++) Column(children: [
              CircleAvatar(radius: 12, backgroundColor: i < done ? AppColors.primary : AppColors.border,
                  child: const Icon(Icons.check, size: 14, color: Colors.white)),
              const SizedBox(height: 4),
              Text(steps[i], style: const TextStyle(fontSize: 10, color: AppColors.muted)),
            ]),
          ]),
        ])),
        const SizedBox(height: 18),
        Text('Updates', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 10),
        _update('Cabling completed', 'Today, 10:30 AM', 'Done'),
        _update('Cameras mounting', 'Scheduled on site', 'Pending'),
        const SizedBox(height: 18),
        ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {}, child: const Text('Ask the agent about this project')),
        const SizedBox(height: 10),
        OutlinedButton(onPressed: () {}, child: const Text('Contact engineer')),
      ]),
    );
  }

  Widget _update(String t, String s, String status) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: AppCard(child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            Text(s, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
          ])),
          StatusChip(status),
        ])));
}
