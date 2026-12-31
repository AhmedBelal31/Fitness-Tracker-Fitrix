import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/routing/routes.dart';

class AnimatedChatFAB extends StatefulWidget {
  final int? unreadCount;

  const AnimatedChatFAB({super.key, this.unreadCount});

  @override
  State<AnimatedChatFAB> createState() => _AnimatedChatFABState();
}

class _AnimatedChatFABState extends State<AnimatedChatFAB>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Scale animation for entrance
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Pulse animation for attention
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _scaleController.forward();
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          //             context,
          //           ).withValues(alpha: 0.4),
          //         Navigator.pushNamed(context, Routes.conversations);
          //           // Lottie Animation
          //           Lottie.asset(
          //
          //           // Unread Badge
          //               top: -8.h,
          //               right: -8.w,
          //                         ? ColorsManager.darkScaffold
          //                         : Colors.white,
          //                   widget.unreadCount! > 9
          //                       ? '9+'
          //                       : '${widget.unreadCount}',
          return InkWell(
            onTap: () {
              Navigator.pushNamed(context, Routes.conversations);
            },
            child: SizedBox(
              width: 90.w,
              height: 90.w,
              child: Lottie.asset(
                'assets/images/chat.json',
                width: 40.w,
                height: 40.w,
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}
