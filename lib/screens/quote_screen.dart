import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});
  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  int _step = 0; // 0 = choose solution, 1 = your details
  String? _selected;
  final _form = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton(onPressed: () =>
          _step == 0 ? Navigator.pop(context) : setState(() => _step = 0))),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Request a quote', style: Theme.of(context).textTheme.headlineSmall),
          Text(_step == 0 ? 'Step 1 of 2 · What do you need?' : 'Step 2 of 2 · Your details',
              style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: (_step + 1) / 2, color: AppColors.primary, backgroundColor: AppColors.border),
          const SizedBox(height: 16),
          Expanded(child: _step == 0 ? _grid() : _details()),
          ElevatedButton(
            onPressed: _selected == null ? null : () {
              if (_step == 0) { setState(() => _step = 1); return; }
              if (_form.currentState!.validate()) {
                // TODO: send to Firebase / email in Step 11 of the plan.
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Quote request sent! RITIS will contact you soon.')));
                Navigator.pop(context);
              }
            },
            child: Text(_step == 0 ? 'Continue' : 'Send request')),
        ]),
      ),
    );
  }

  Widget _grid() => GridView.count(
        crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.35,
        children: [
          for (final s in solutions) GestureDetector(
            onTap: () => setState(() => _selected = s.title),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _selected == s.title ? AppColors.primary : AppColors.border,
                    width: _selected == s.title ? 2 : 1)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(s.icon, color: AppColors.primary),
                const Spacer(),
                Text(s.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                Text(s.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 10, color: AppColors.muted)),
              ]),
            ),
          ),
        ]);

  Widget _details() {
    String? req(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;
    return Form(key: _form, child: ListView(children: [
      Text('Solution: $_selected', style: const TextStyle(color: AppColors.primaryDark, fontWeight: FontWeight.w600)),
      const FieldLabel('Full name'), TextFormField(validator: req, decoration: const InputDecoration(hintText: 'Your name')),
      const FieldLabel('Company'), TextFormField(decoration: const InputDecoration(hintText: 'Company name')),
      const FieldLabel('Phone or email'), TextFormField(validator: req, decoration: const InputDecoration(hintText: '+966 ...')),
      const FieldLabel('Project description'),
      TextFormField(maxLines: 4, validator: req, decoration: const InputDecoration(hintText: 'Tell us about your site...')),
      const SizedBox(height: 16),
    ]));
  }
}
