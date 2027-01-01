import 'package:fitrix/core/di/get_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/networking/token_manager.dart';
import '../../core/routing/routes.dart';
import '../../core/theming/app_colors.dart';
import '../auth/presentation/cubits/auth_check/auth_check_cubit.dart';
import 'widgets/splash_screen/splash_auth_navigator.dart';
import 'widgets/splash_screen/splash_screen_animations.dart';
import 'widgets/splash_screen_body.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final SplashScreenAnimations _animations;
  final TokenManager _tokenManager = TokenManager.instance;
  bool _hasNavigated = false;

  @override
  void initState() {
    super.initState();
    _animations = SplashScreenAnimations(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );
  }

  @override
  void dispose() {
    _animations.dispose();
    super.dispose();
  }

  void _completeWithRoute(String route) {
    if (_hasNavigated) return;
    _animations.exitController.forward().then((_) {
      if (!mounted || _hasNavigated) return;
      _hasNavigated = true;
      navigateFromSplash(context, route);
    });
  }

  Future<void> _handleAuthState(
    BuildContext context,
    AuthCheckState state,
  ) async {
    if (state is AuthCheckAuthenticated) {
      await _animations.playIntro();
      final route = await resolveAuthenticatedSplashRoute(
        role: state.user.role,
        tokenManager: _tokenManager,
      );
      if (!mounted) return;
      _completeWithRoute(route);
    } else if (state is AuthCheckUnauthenticated) {
      await _animations.playIntro();
      if (!mounted) return;
      _completeWithRoute(Routes.loginScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.get<AuthCheckCubit>()..checkAuthStatus(),
      child: BlocListener<AuthCheckCubit, AuthCheckState>(
        listener: _handleAuthState,
        child: Scaffold(
          backgroundColor: ColorsManager.getScaffoldBackground(context),
          body: SplashScreenBody(
            backgroundController: _animations.backgroundController,
            logoController: _animations.logoController,
            textController: _animations.textController,
            exitController: _animations.exitController,
            exitFadeAnimation: _animations.exitFade,
            backgroundAnimation: _animations.background,
            logoFadeAnimation: _animations.logoFade,
            logoScaleAnimation: _animations.logoScale,
            textSlideAnimation: _animations.textSlide,
            textFadeAnimation: _animations.textFade,
          ),
        ),
      ),
    );
  }
}
