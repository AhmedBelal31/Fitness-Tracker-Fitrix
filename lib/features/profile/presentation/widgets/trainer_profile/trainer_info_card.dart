import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerInfoCard extends StatelessWidget {
  const TrainerInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: ColorsManager.cardShadow,
      ),
      child: Column(
        children: [
          _InfoTile(
            icon: Icons.phone,
            title: s.phone_number,
            value: '+20 123 456 7890',
          ),
          const Divider(color: ColorsManager.lightBorder, height: 1),
          _InfoTile(
            icon: Icons.calendar_today,
            title: s.member_since,
            value: 'January 2022',
          ),
          const Divider(color: ColorsManager.lightBorder, height: 1),
          _InfoTile(icon: Icons.person, title: 'Role', value: s.trainer),
          const Divider(color: ColorsManager.lightBorder, height: 1),
          const _InfoTile(
            icon: Icons.badge,
            title: 'Certificate',
            value: 'NASM Certified',
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: ColorsManager.primaryGreen),
      title: Text(title, style: TextStyles.bodySmall),
      subtitle: Text(value, style: TextStyles.font14PrimaryTextMedium),
    );
  }
}
