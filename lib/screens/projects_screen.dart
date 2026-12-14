import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(padding: const EdgeInsets.all(18), children: [
          Text('Projects', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          for (final p in projects) Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: AppCard(
              onTap: () => Navigator.pushNamed(context, '/project', arguments: p),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text('${p.client} · Ref ${p.ref}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: p.progress, minHeight: 5, color: AppColors.primary,
                    backgroundColor: AppColors.border, borderRadius: BorderRadius.circular(4)),
                const SizedBox(height: 8),
                Row(children: [StatusChip(p.status), const Spacer(),
                  Text('${(p.progress * 100).round()}%', style: const TextStyle(color: AppColors.primary, fontSize: 12))]),
              ]),
            ),
          ),
        ]),
      );
}
