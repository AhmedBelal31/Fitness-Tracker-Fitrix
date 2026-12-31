import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

class SectionExercisesFab extends StatefulWidget {
  final String sectionId;
  final VoidCallback onPressed;

  const SectionExercisesFab({
    super.key,
    required this.sectionId,
    required this.onPressed,
  });

  @override
  State<SectionExercisesFab> createState() => _SectionExercisesFabState();
}

class _SectionExercisesFabState extends State<SectionExercisesFab>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foregroundColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: RotationTransition(
        turns: _rotationAnimation,
        child: FloatingActionButton.extended(
          onPressed: widget.onPressed,
          backgroundColor: ColorsManager.getPrimaryGreen(context),
          foregroundColor: foregroundColor,
          icon: Icon(Icons.add, color: foregroundColor),
          label: Text(
            S.of(context).create_custom,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: foregroundColor,
            ),
          ),
          heroTag: 'create_custom_fab_${widget.sectionId}',
        ),
      ),
    );
  }
}
