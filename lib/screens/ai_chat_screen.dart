import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class _Msg { final String text; final bool me; _Msg(this.text, this.me); }

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});
  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends State<AiChatScreen> {
  final _ctrl = TextEditingController();
  final List<_Msg> _msgs = [
    _Msg('Need help, please could you :)', true),
    _Msg('Happy to help. I recommend a combined security package.', false),
  ];

  // Demo reply. Later, connect this to a real AI service / backend.
  void _send([String? preset]) {
    final t = (preset ?? _ctrl.text).trim();
    if (t.isEmpty) return;
    setState(() {
      _msgs.add(_Msg(t, true));
      _msgs.add(_Msg('Thanks! An engineer will follow up on "$t".', false));
    });
    _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(children: [
        const ListTile(
          leading: CircleAvatar(backgroundColor: AppColors.text,
              child: Icon(Icons.smart_toy_outlined, color: Colors.white, size: 18)),
          title: Text('Ritis Bot', style: TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('● Online', style: TextStyle(color: AppColors.primary, fontSize: 11))),
        Expanded(child: ListView(padding: const EdgeInsets.all(16), children: [
          for (final m in _msgs) Align(
            alignment: m.me ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              constraints: const BoxConstraints(maxWidth: 280),
              decoration: BoxDecoration(
                color: m.me ? AppColors.text : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: m.me ? null : Border.all(color: AppColors.border)),
              child: Text(m.text, style: TextStyle(fontSize: 13, color: m.me ? Colors.white : AppColors.text)))),
          _packageCard(context),
        ])),
        SizedBox(height: 36, child: ListView(scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            for (final s in ['Ask for pricing', 'Talk to engineer', 'Request a ticket'])
              Padding(padding: const EdgeInsets.only(right: 8),
                child: ActionChip(label: Text(s, style: const TextStyle(fontSize: 11, color: AppColors.primaryDark)),
                  side: const BorderSide(color: AppColors.primary), onPressed: () => _send(s))),
          ])),
        Padding(padding: const EdgeInsets.all(12), child: TextField(
          controller: _ctrl, onSubmitted: (_) => _send(),
          decoration: InputDecoration(hintText: 'Message Ritis...',
            suffixIcon: IconButton(icon: const Icon(Icons.send, color: AppColors.primary), onPressed: _send)))),
      ]),
    );
  }

  Widget _packageCard(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Security System package', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('• IP CCTV with NVR\n• Access control\n• Intrusion detection',
              style: TextStyle(color: AppColors.muted, fontSize: 12, height: 1.5)),
          const SizedBox(height: 12),
          ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, minimumSize: const Size.fromHeight(40)),
              onPressed: () => Navigator.pushNamed(context, '/quote'), child: const Text('Request a quote')),
          const SizedBox(height: 8),
          OutlinedButton(style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(40)),
              onPressed: () {}, child: const Text('View solution')),
        ]));
}
