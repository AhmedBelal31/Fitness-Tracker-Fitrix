import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import 'stat_card/stat_card_content.dart';

class StatCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final int index;

  const StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    this.index = 0,
    super.key,
  });

  @override
  State<StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<StatCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatingAnimation;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1000 + (widget.index * 350)),
      vsync: this,
    );
    _floatingAnimation = Tween<double>(
      begin: -8.0,
      end: 8.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _scaleAnimation = Tween<double>(
      begin: 0.97,
      end: 1.03,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(milliseconds: widget.index * 100), () {
        if (mounted) _controller.repeat(reverse: true);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        final floating = _floatingAnimation.value;
        final scale = _scaleAnimation.value;
        return Transform.translate(
          offset: Offset(0, floating),
          child: Transform.scale(
            scale: scale,
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: ColorsManager.cardBackground,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 15 + (scale * 5),
                    spreadRadius: 1,
                    offset: Offset(0, 4 + floating / 3),
                  ),
                  BoxShadow(
                    color: widget.color.withValues(alpha: 0.15),
                    blurRadius: 8 + (scale * 3),
                    offset: Offset(0, 2 + floating / 4),
                  ),
                ],
              ),
              child: child,
            ),
          ),
        );
      },
      child: StatCardContent(
        icon: widget.icon,
        title: widget.title,
        value: widget.value,
        subtitle: widget.subtitle,
        color: widget.color,
        index: widget.index,
      ),
    );
  }
}
