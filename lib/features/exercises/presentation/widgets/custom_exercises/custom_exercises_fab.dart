import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class CustomExercisesFab extends StatelessWidget {
  final AnimationController animationController;
  final VoidCallback onPressed;

  const CustomExercisesFab({
    super.key,
    required this.animationController,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return ScaleTransition(
      scale: CurvedAnimation(
        parent: animationController,
        curve: Curves.elasticOut,
      ),
      child: FloatingActionButton.extended(
        onPressed: onPressed,
        backgroundColor: ColorsManager.getPrimaryGreen(context),
        foregroundColor: foregroundColor,
        elevation: 4,
        icon: Icon(Icons.add, color: foregroundColor),
        label: Text(
          S.of(context).create_custom_exercise,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: foregroundColor,
          ),
        ),
      ),
    );
  }
}
