import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onOpenChat, onSeeProjects;
  const HomeScreen({super.key, required this.onOpenChat, required this.onSeeProjects});
  @override
  Widget build(BuildContext context) {
    final p = projects.first;
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(18), children: [
        Row(children: [const RitisLogo(size: 22), const Spacer(),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))]),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: AppColors.primaryDark, borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('YOUR TECHNOLOGY PARTNER',
                style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1)),
            const SizedBox(height: 6),
            const Text('How can we help you today?',
                style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            const Text('Explore solutions or ask our AI assistant.',
                style: TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size(0, 42),
                    shape: const StadiumBorder()),
                onPressed: onOpenChat, icon: const Icon(Icons.add, size: 18), label: const Text('New chat'))),
              const SizedBox(width: 10),
              CircleAvatar(backgroundColor: Colors.white,
                child: IconButton(onPressed: onOpenChat, icon: const Icon(Icons.search, color: AppColors.primaryDark))),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        Text('Quick actions', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _action(context, Icons.request_quote_outlined, 'Request a quote', '/quote')),
          const SizedBox(width: 10),
          Expanded(child: _action(context, Icons.build_outlined, 'Report a fault', '/fault')),
        ]),
        const SizedBox(height: 20),
        Row(children: [
          Text('Your projects', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const Spacer(),
          TextButton(onPressed: onSeeProjects, child: const Text('See all', style: TextStyle(color: AppColors.primary))),
        ]),
        AppCard(
          onTap: () => Navigator.pushNamed(context, '/project', arguments: p),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            Text('${p.client} · Ref ${p.ref}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
            const SizedBox(height: 10),
            Row(children: [StatusChip(p.status), const Spacer(),
              Text('${(p.progress * 100).round()}%', style: const TextStyle(color: AppColors.primary, fontSize: 12))]),
          ]),
        ),
      ]),
    );
  }

  Widget _action(BuildContext c, IconData icon, String label, String route) => AppCard(
        onTap: () => Navigator.pushNamed(c, route),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ]));
}
