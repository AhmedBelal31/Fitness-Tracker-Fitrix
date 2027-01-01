import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import 'role_option/role_option_decoration.dart';
import 'role_option/role_selected_badge.dart';

class RegisterRoleOption extends StatelessWidget {
  final int role;
  final String label;
  final IconData icon;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const RegisterRoleOption({
    super.key,
    required this.role,
    required this.label,
    required this.icon,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(20),
        decoration: buildRoleOptionDecoration(
          context: context,
          isDark: isDark,
          isSelected: isSelected,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? primaryGreen.withValues(alpha: isDark ? 0.2 : 0.1)
                    : (isDark
                          ? ColorsManager.darkSurfaceElevated
                          : ColorsManager.grey100),
                border: isSelected
                    ? Border.all(
                        color: primaryGreen.withValues(alpha: 0.3),
                        width: 2,
                      )
                    : null,
              ),
              child: Icon(
                icon,
                size: 36,
                color: isSelected
                    ? primaryGreen
                    : (isDark
                          ? Colors.white.withValues(alpha: 0.5)
                          : ColorsManager.grey600),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? primaryGreen
                    : ColorsManager.getPrimaryText(context),
                letterSpacing: 0.3,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: ColorsManager.getSecondaryText(
                  context,
                ).withValues(alpha: 0.8),
                height: 1.3,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (isSelected) ...[
              const SizedBox(height: 12),
              RoleSelectedBadge(isDark: isDark),
            ],
          ],
        ),
      ),
    );
  }
}
