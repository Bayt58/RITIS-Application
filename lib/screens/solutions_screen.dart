import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class SolutionsScreen extends StatefulWidget {
  const SolutionsScreen({super.key});
  @override
  State<SolutionsScreen> createState() => _SolutionsScreenState();
}

class _SolutionsScreenState extends State<SolutionsScreen> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    final list = solutions.where((s) =>
        '${s.title} ${s.subtitle}'.toLowerCase().contains(_q.toLowerCase())).toList();
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(18), children: [
        Text('Solutions', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        TextField(
          onChanged: (v) => setState(() => _q = v),
          decoration: const InputDecoration(hintText: 'Search solutions',
              suffixIcon: Icon(Icons.search, color: AppColors.primary))),
        const SizedBox(height: 12),
        for (final s in list) Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppCard(
            onTap: () => showModalBottomSheet(context: context, builder: (_) => _detail(context, s)),
            child: Row(children: [
              Container(padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(8)),
                child: Icon(s.icon, color: AppColors.text)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(s.subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ])),
              const Icon(Icons.chevron_right, color: AppColors.muted),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _detail(BuildContext context, Solution s) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(s.icon, color: AppColors.primary, size: 36),
          const SizedBox(height: 10),
          Text(s.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(s.subtitle, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () { Navigator.pop(context); Navigator.pushNamed(context, '/quote'); },
              child: const Text('Request a quote')),
        ]));
}
