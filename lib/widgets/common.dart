import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RitisLogo extends StatelessWidget {
  final double size;
  const RitisLogo({super.key, this.size = 20});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.change_history, color: AppColors.primary, size: size + 4),
        const SizedBox(width: 6),
        Text('RITIS', style: TextStyle(fontWeight: FontWeight.w800, fontSize: size, letterSpacing: 1)),
      ]);
}

class AppCard extends StatelessWidget {
  final Widget child; final EdgeInsets padding; final VoidCallback? onTap;
  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(14), this.onTap});
  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12), onTap: onTap,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border)),
            child: child),
        ),
      );
}

class FieldLabel extends StatelessWidget {
  final String text;
  const FieldLabel(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)));
}

class StatusChip extends StatelessWidget {
  final String label;
  const StatusChip(this.label, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = label == 'Done' ? AppColors.primaryDark
        : label == 'Pending' ? AppColors.pending : AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: c.withOpacity(.12), borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: c, fontSize: 11, fontWeight: FontWeight.w600)));
  }
}

class SelectChip extends StatelessWidget {
  final String label; final bool selected; final VoidCallback onTap; final Color color;
  const SelectChip({super.key, required this.label, required this.selected, required this.onTap,
      this.color = AppColors.primaryDark});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? color : AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: selected ? color : AppColors.border)),
          child: Text(label, style: TextStyle(fontSize: 12,
              color: selected ? Colors.white : AppColors.text, fontWeight: FontWeight.w500))),
      );
}
