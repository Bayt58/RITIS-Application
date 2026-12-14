import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ReportFaultScreen extends StatefulWidget {
  const ReportFaultScreen({super.key});
  @override
  State<ReportFaultScreen> createState() => _ReportFaultScreenState();
}

class _ReportFaultScreenState extends State<ReportFaultScreen> {
  String _system = faultSystems.first;
  String _urgency = 'Normal';
  final _desc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 0, 18, 18), children: [
        Text('Report a fault', style: Theme.of(context).textTheme.headlineSmall),
        const Text('An engineer is assigned within 2 hours.', style: TextStyle(color: AppColors.muted, fontSize: 12)),
        const FieldLabel('Which system?'),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final s in faultSystems)
            SelectChip(label: s, selected: _system == s, onTap: () => setState(() => _system = s)),
        ]),
        const FieldLabel('How urgent?'),
        Row(children: [
          for (final u in ['Low', 'Normal', 'Urgent']) Expanded(child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: SelectChip(label: u, selected: _urgency == u,
                color: u == 'Urgent' ? AppColors.urgent : AppColors.primaryDark,
                onTap: () => setState(() => _urgency = u)))),
        ]),
        const FieldLabel('What happened?'),
        TextField(controller: _desc, maxLines: 4,
            decoration: const InputDecoration(hintText: 'Camera 4 at the main gate has no image since this morning...')),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.photo_camera_outlined),
              label: const Text('Add photo'))),
          const SizedBox(width: 10),
          const Expanded(child: AppCard(child: Text('Project\nAl Falah · #2041', style: TextStyle(fontSize: 12)))),
        ]),
        const SizedBox(height: 28),
        ElevatedButton(onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Fault reported: $_system ($_urgency)')));
          Navigator.pop(context);
        }, child: const Text('Submit report')),
      ]),
    );
  }
}
