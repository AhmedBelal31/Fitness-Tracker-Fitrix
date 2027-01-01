import 'package:fitrix/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class FramedStatCard extends StatefulWidget {
  final IconData icon;
  final String value;
  final String label;
  final String status;
  final Color color;

  const FramedStatCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.status,
    required this.color,
  });

  @override
  State<FramedStatCard> createState() => _FramedStatCardState();
}

class _FramedStatCardState extends State<FramedStatCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
    _scaleAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fgColor = isDark ? ColorsManager.darkScaffold : Colors.white;

    return AnimatedBuilder(
      animation: _breathController,
      builder: (_, child) =>
          Transform.scale(scale: _scaleAnimation.value, child: child),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: widget.color.withValues(alpha: isDark ? 0.5 : 0.4),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : widget.color.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 5.h),
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: isDark ? 0.2 : 0.15),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(14.r),
                  ),
                ),
                child: Text(
                  widget.status,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.aBeeZee(
                    color: widget.color,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              widget.color,
                              widget.color.withValues(alpha: 0.7),
                            ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: widget.color.withValues(alpha: 0.3),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Icon(widget.icon, color: fgColor, size: 18.sp),
                      ),
                      SizedBox(height: 4.h),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.value,
                            style: GoogleFonts.aBeeZee(
                              color: ColorsManager.getPrimaryText(context),
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                          ),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Flexible(
                        child: Text(
                          widget.label,
                          style: GoogleFonts.aBeeZee(
                            color: ColorsManager.getSecondaryText(context),
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
