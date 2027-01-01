import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'splash_body/splash_app_title.dart';
import 'splash_body/splash_background_gradient.dart';
import 'splash_body/splash_loading_indicator.dart';
import 'splash_body/splash_logo.dart';
import 'splash_body/splash_particles.dart';

class SplashScreenBody extends StatelessWidget {
  const SplashScreenBody({
    super.key,
    required this.backgroundController,
    required this.logoController,
    required this.textController,
    required this.exitController,
    required this.exitFadeAnimation,
    required this.backgroundAnimation,
    required this.logoFadeAnimation,
    required this.logoScaleAnimation,
    required this.textSlideAnimation,
    required this.textFadeAnimation,
  });

  final AnimationController backgroundController;
  final AnimationController logoController;
  final AnimationController textController;
  final AnimationController exitController;
  final Animation<double> exitFadeAnimation;
  final Animation<double> backgroundAnimation;
  final Animation<double> logoFadeAnimation;
  final Animation<double> logoScaleAnimation;
  final Animation<Offset> textSlideAnimation;
  final Animation<double> textFadeAnimation;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnimatedBuilder(
      animation: Listenable.merge([
        backgroundController,
        logoController,
        textController,
        exitController,
      ]),
      builder: (context, _) {
        return FadeTransition(
          opacity: exitFadeAnimation,
          child: Container(
            decoration: BoxDecoration(
              gradient: buildSplashBackgroundGradient(
                isDark: isDark,
                progress: backgroundAnimation.value,
              ),
            ),
            child: Stack(
              children: [
                if (isDark)
                  Positioned.fill(
                    child: FadeTransition(
                      opacity: logoFadeAnimation,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment.center,
                            radius: 0.8,
                            colors: [
                              ColorsManager.darkPrimaryGreen.withValues(
                                alpha: 0.08 * backgroundAnimation.value,
                              ),
                              ColorsManager.darkSecondaryGreen.withValues(
                                alpha: 0.04 * backgroundAnimation.value,
                              ),
                              Colors.transparent,
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SplashLogo(
                        fadeAnimation: logoFadeAnimation,
                        scaleAnimation: logoScaleAnimation,
                      ),
                      const SizedBox(height: 50),
                      SplashAppTitle(
                        slideAnimation: textSlideAnimation,
                        fadeAnimation: textFadeAnimation,
                      ),
                      const SizedBox(height: 70),
                      SplashLoadingIndicator(fadeAnimation: textFadeAnimation),
                      const SizedBox(height: 50),
                      FadeTransition(
                        opacity: textFadeAnimation,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            s.transformYourLife,
                            style: TextStyle(
                              fontSize: isDark ? 13 : 12,
                              color: ColorsManager.getSecondaryText(
                                context,
                              ).withValues(alpha: 0.8),
                              letterSpacing: isDark ? 0.8 : 0.5,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isDark) SplashParticles(fadeAnimation: logoFadeAnimation),
              ],
            ),
          ),
        );
      },
    );
  }
}
