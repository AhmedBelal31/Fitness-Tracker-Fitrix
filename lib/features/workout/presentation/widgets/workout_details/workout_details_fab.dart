import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class WorkoutDetailsFab extends StatelessWidget {
  final Animation<double> scaleAnimation;
  final VoidCallback onPressed;

  const WorkoutDetailsFab({
    super.key,
    required this.scaleAnimation,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return ScaleTransition(
      scale: scaleAnimation,
      child: FloatingActionButton.extended(
        onPressed: onPressed,
        backgroundColor: ColorsManager.getPrimaryGreen(context),
        icon: Icon(Icons.add, color: fgColor),
        label: Text(
          s.add_exercise,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: fgColor,
          ),
        ),
      ),
    );
  }
}
