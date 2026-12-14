import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    Widget item(IconData i, String t, {Color c = AppColors.text}) =>
        ListTile(leading: Icon(i, color: c, size: 20), title: Text(t, style: TextStyle(fontSize: 13, color: c)), onTap: () {});
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(18), children: [
        const RitisLogo(),
        const SizedBox(height: 16),
        const ListTile(
          leading: CircleAvatar(backgroundColor: AppColors.text, child: Icon(Icons.person, color: Colors.white)),
          title: Text('Mohammed Reyad', style: TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text('Client', style: TextStyle(fontSize: 12)),
          trailing: Icon(Icons.edit_outlined)),
        item(Icons.event_busy_outlined, 'Request Leave'),
        item(Icons.support_agent_outlined, 'IT Service Desk'),
        item(Icons.notifications_none, 'Notification'),
        item(Icons.language, 'Languages'),
        item(Icons.report_outlined, 'Generate report', c: AppColors.urgent),
        const SizedBox(height: 12),
        TextButton(
          style: TextButton.styleFrom(backgroundColor: AppColors.urgent.withOpacity(.08)),
          onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/signin', (_) => false),
          child: const Text('Logout', style: TextStyle(color: AppColors.urgent))),
      ]),
    );
  }
}
