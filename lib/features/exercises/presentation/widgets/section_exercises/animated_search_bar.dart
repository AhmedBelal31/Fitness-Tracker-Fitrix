import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedSearchBar extends StatefulWidget {
  final String hintText;
  final ValueChanged<String> onChanged;

  const AnimatedSearchBar({
    super.key,
    required this.hintText,
    required this.onChanged,
  });

  @override
  State<AnimatedSearchBar> createState() => _AnimatedSearchBarState();
}

class _AnimatedSearchBarState extends State<AnimatedSearchBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ScaleTransition(
      scale: _scaleAnimation,
      child: TextField(
        onChanged: widget.onChanged,
        style: TextStyle(color: ColorsManager.getPrimaryText(context)),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(color: ColorsManager.getSecondaryText(context)),
          prefixIcon: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            builder: (_, value, _) => Transform.rotate(
              angle: value * 0.5,
              child: Icon(
                Icons.search,
                color: ColorsManager.getPrimaryGreen(context),
              ),
            ),
          ),
          filled: true,
          fillColor: isDark
              ? ColorsManager.darkInputBackground
              : ColorsManager.lightInputBackground,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
