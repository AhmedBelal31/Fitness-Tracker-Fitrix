import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutInfoCard extends StatelessWidget {
  const AboutInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dividerColor = isDark
        ? ColorsManager.darkBorder
        : ColorsManager.lightBorder;

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _AboutInfoTile(icon: Icons.info, title: s.version, value: '1.0.0'),
          Divider(color: dividerColor, height: 1),
          _AboutInfoTile(icon: Icons.build, title: s.buildNumber, value: '100'),
          Divider(color: dividerColor, height: 1),
          _AboutInfoTile(
            icon: Icons.code,
            title: s.developer,
            value: s.fitrixTeam,
          ),
          Divider(color: dividerColor, height: 1),
          _AboutInfoTile(
            icon: Icons.web,
            title: s.website,
            value: 'www.fitrix.com',
          ),
        ],
      ),
    );
  }
}

class _AboutInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _AboutInfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: primaryGreen, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          color: ColorsManager.getSecondaryText(context),
        ),
      ),
      trailing: Text(
        value,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: ColorsManager.getPrimaryText(context),
        ),
      ),
    );
  }
}
