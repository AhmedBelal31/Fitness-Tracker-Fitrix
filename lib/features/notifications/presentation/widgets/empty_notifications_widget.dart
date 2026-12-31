import 'empty_notifications_particles_painter.dart';
import 'enhanced_3d_bell_painter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import 'dart:math' as math;

class EmptyNotificationsWidget extends StatefulWidget {
  const EmptyNotificationsWidget({super.key});

  @override
  State<EmptyNotificationsWidget> createState() =>
      _EmptyNotificationsWidgetState();
}

class _EmptyNotificationsWidgetState extends State<EmptyNotificationsWidget>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _rotateController;
  late AnimationController _particleController;
  late AnimationController _shimmerController;

  late Animation<double> _floatAnimation;
  late Animation<double> _rotateAnimation;
  late Animation<double> _particleAnimation;
  late Animation<double> _shimmerAnimation;

  final List<Particle> _particles = [];

  @override
  void initState() {
    super.initState();

    // Float animation
    _floatController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: -15, end: 15).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    // Subtle rotate animation
    _rotateController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();

    _rotateAnimation = Tween<double>(begin: -0.05, end: 0.05).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
    );

    // Particle animation
    _particleController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat();

    _particleAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_particleController);

    // Shimmer animation
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    _shimmerAnimation = Tween<double>(begin: -1, end: 2).animate(
      CurvedAnimation(parent: _shimmerController, curve: Curves.easeInOut),
    );

    // Initialize particles
    _initParticles();
  }

  void _initParticles() {
    final random = math.Random();
    for (int i = 0; i < 20; i++) {
      _particles.add(
        Particle(
          x: random.nextDouble() * 200 - 100,
          y: random.nextDouble() * 200 - 100,
          size: random.nextDouble() * 3 + 1,
          speed: random.nextDouble() * 0.5 + 0.2,
          angle: random.nextDouble() * math.pi * 2,
        ),
      );
    }
  }

  @override
  void dispose() {
    _floatController.dispose();
    _rotateController.dispose();
    _particleController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated Bell with Particles
          AnimatedBuilder(
            animation: Listenable.merge([
              _floatController,
              _rotateController,
              _particleController,
              _shimmerController,
            ]),
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _floatAnimation.value),
                child: Transform.rotate(
                  angle: _rotateAnimation.value,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Particles background
                      CustomPaint(
                        size: Size(250.w, 250.h),
                        painter: ParticlesPainter(
                          particles: _particles,
                          animationValue: _particleAnimation.value,
                          primaryColor: ColorsManager.getPrimaryGreen(context),
                        ),
                      ),

                      // Main Bell
                      CustomPaint(
                        size: Size(200.w, 200.h),
                        painter: Enhanced3DBellPainter(
                          primaryColor: ColorsManager.getPrimaryGreen(context),
                          secondaryColor: ColorsManager.getSecondaryGreen(
                            context,
                          ),
                          isDark:
                              Theme.of(context).brightness == Brightness.dark,
                          shimmerValue: _shimmerAnimation.value,
                        ),
                      ),

                      // Glow effect
                      Container(
                        width: 200.w,
                        height: 200.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: ColorsManager.getPrimaryGreen(
                                context,
                              ).withValues(alpha: 0.3),
                              blurRadius: 40,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 48.h),

          // Animated Text with Shimmer
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, 20 * (1 - value)),
                  child: child,
                ),
              );
            },
            child: ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  colors: [
                    ColorsManager.getPrimaryText(context),
                    ColorsManager.getPrimaryGreen(context),
                    ColorsManager.getPrimaryText(context),
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ).createShader(bounds);
              },
              child: Text(
                s.no_notifications,
                style: TextStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          SizedBox(height: 12.h),

          // Description with fade-in
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOut,
            builder: (context, value, child) {
              return Opacity(opacity: value, child: child);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 48.w),
              child: Text(
                s.no_notifications_desc,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15.sp,
                  color: ColorsManager.getSecondaryText(context),
                  height: 1.5,
                ),
              ),
            ),
          ),

          SizedBox(height: 32.h),

          // Decorative dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: Duration(milliseconds: 1200 + (index * 100)),
                curve: Curves.elasticOut,
                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
                },
                child: Container(
                  width: 8.w,
                  height: 8.h,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        ColorsManager.getPrimaryGreen(context),
                        ColorsManager.getSecondaryGreen(context),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: ColorsManager.getPrimaryGreen(
                          context,
                        ).withValues(alpha: 0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
