import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class ForgotPasswordInfoBanner extends StatelessWidget {
  final bool isDark;

  const ForgotPasswordInfoBanner({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final accentColor = isDark
        ? ColorsManager.darkPrimaryGreen
        : ColorsManager.info;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? ColorsManager.darkSurface.withValues(alpha: 0.6)
            : ColorsManager.info.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: accentColor, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              S.of(context).resetPasswordInfo,
              style: TextStyle(
                fontSize: 13,
                color: ColorsManager.getSecondaryText(context),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
