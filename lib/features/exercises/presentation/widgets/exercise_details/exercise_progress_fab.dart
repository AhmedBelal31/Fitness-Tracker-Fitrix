import 'package:flutter/material.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../generated/l10n.dart';

class ExerciseProgressFab extends StatefulWidget {
  final String exerciseId;
  final VoidCallback onPressed;

  const ExerciseProgressFab({
    super.key,
    required this.exerciseId,
    required this.onPressed,
  });

  @override
  State<ExerciseProgressFab> createState() => _ExerciseProgressFabState();
}

class _ExerciseProgressFabState extends State<ExerciseProgressFab>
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
    final s = S.of(context);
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
          icon: Icon(Icons.show_chart, color: foregroundColor),
          label: Text(
            s.view_progress,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: foregroundColor,
            ),
          ),
          heroTag: 'progress_fab_${widget.exerciseId}',
        ),
      ),
    );
  }
}
