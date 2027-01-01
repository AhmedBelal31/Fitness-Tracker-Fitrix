import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

class AnimatedFilterChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int index;

  const AnimatedFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.index = 0,
  });

  @override
  State<AnimatedFilterChip> createState() => _AnimatedFilterChipState();
}

class _AnimatedFilterChipState extends State<AnimatedFilterChip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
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
    final selectedFg = isDark ? ColorsManager.darkScaffold : Colors.white;

    return ScaleTransition(
      scale: Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut)),
      child: FilterChip(
        checkmarkColor: selectedFg,
        label: Text(widget.label),
        selected: widget.isSelected,
        onSelected: (_) => widget.onTap(),
        backgroundColor: Theme.of(context).cardTheme.color,
        selectedColor: ColorsManager.getPrimaryGreen(context),
        labelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: widget.isSelected
              ? selectedFg
              : ColorsManager.getPrimaryText(context),
        ),
      ),
    );
  }
}
