import 'package:flutter/material.dart';

class SplashScreenAnimations {
  final AnimationController logoController;
  final AnimationController textController;
  final AnimationController backgroundController;
  final AnimationController exitController;

  late final Animation<double> logoScale;
  late final Animation<double> logoFade;
  late final Animation<double> textFade;
  late final Animation<Offset> textSlide;
  late final Animation<double> background;
  late final Animation<double> exitFade;

  SplashScreenAnimations(TickerProvider vsync)
    : logoController = AnimationController(
        duration: const Duration(milliseconds: 1200),
        vsync: vsync,
      ),
      textController = AnimationController(
        duration: const Duration(milliseconds: 800),
        vsync: vsync,
      ),
      backgroundController = AnimationController(
        duration: const Duration(milliseconds: 2000),
        vsync: vsync,
      ),
      exitController = AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: vsync,
      ) {
    logoScale = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: logoController, curve: Curves.elasticOut),
    );
    logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: logoController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
      ),
    );
    textSlide = Tween<Offset>(begin: const Offset(0.0, 1.0), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: textController, curve: Curves.easeOutCubic),
        );
    textFade = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: textController, curve: Curves.easeInOut));
    background = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: backgroundController, curve: Curves.easeInOut),
    );
    exitFade = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: exitController, curve: Curves.easeInOut));
  }

  Future<void> playIntro() async {
    backgroundController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    logoController.forward();
    await Future.delayed(const Duration(milliseconds: 600));
    textController.forward();
    await Future.delayed(const Duration(milliseconds: 1500));
  }

  void dispose() {
    logoController.dispose();
    textController.dispose();
    backgroundController.dispose();
    exitController.dispose();
  }
}
