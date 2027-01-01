import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class ForgotPasswordBackButton extends StatelessWidget {
  final bool isDark;

  const ForgotPasswordBackButton({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:
            (isDark ? ColorsManager.darkSurface : ColorsManager.cardBackground)
                .withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
            blurRadius: isDark ? 12 : 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Navigator.of(context).pop(),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: ColorsManager.getPrimaryGreen(context),
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
