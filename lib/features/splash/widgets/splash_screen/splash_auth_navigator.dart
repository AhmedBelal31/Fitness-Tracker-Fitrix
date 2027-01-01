import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import 'package:fitrix/core/routing/page_transitions.dart';
import 'package:fitrix/core/routing/routes.dart';
import 'package:fitrix/features/auth/presentation/screens/login_screen.dart';
import 'package:fitrix/features/host/presentation/screens/trainer_host_screen.dart';
import 'package:fitrix/features/host/presentation/screens/user_host_screen.dart';
import 'package:flutter/material.dart';

Future<String> resolveAuthenticatedSplashRoute({
  required int? role,
  required TokenManager tokenManager,
}) async {
  final cachedRole = await tokenManager.getUserRole();
  if (cachedRole != role) {
    AppLogger.w('Role mismatch detected on splash; syncing');
    if (role != null) {
      await tokenManager.saveUserRole(role);
    }
  }

  if (role == 1) return Routes.userHostScreen;
  if (role == 2) return Routes.trainerHostScreen;

  AppLogger.w('Unknown role on splash; defaulting to User home');
  return Routes.userHostScreen;
}

void navigateFromSplash(BuildContext context, String route) {
  final Widget destination = switch (route) {
    Routes.userHostScreen => const UserHostScreen(),
    Routes.trainerHostScreen => const TrainerHostScreen(),
    _ => const LoginScreen(),
  };

  Navigator.of(context).pushReplacement(
    PageTransitions.slideWithLocale(
      destination,
      settings: RouteSettings(name: route),
    ),
  );
}
