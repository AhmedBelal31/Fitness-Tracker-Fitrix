import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class ProfileHeaderName extends StatelessWidget {
  final String firstName;
  final String lastName;
  final bool isDark;

  const ProfileHeaderName({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 10 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Text(
        '$firstName $lastName',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: isDark ? ColorsManager.darkScaffold : Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
