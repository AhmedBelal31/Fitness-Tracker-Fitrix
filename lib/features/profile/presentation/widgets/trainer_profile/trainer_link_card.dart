import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrainerLinkItem {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const TrainerLinkItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });
}

class TrainerLinkCard extends StatelessWidget {
  final List<TrainerLinkItem> items;

  const TrainerLinkCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: ColorsManager.cardShadow,
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            ListTile(
              leading: Icon(items[i].icon, color: ColorsManager.primaryGreen),
              title: Text(items[i].title, style: TextStyles.bodyMedium),
              trailing: const Icon(
                Icons.chevron_right,
                color: ColorsManager.lightText,
              ),
              onTap: items[i].onTap,
            ),
            if (i < items.length - 1)
              const Divider(color: ColorsManager.lightBorder, height: 1),
          ],
        ],
      ),
    );
  }
}
