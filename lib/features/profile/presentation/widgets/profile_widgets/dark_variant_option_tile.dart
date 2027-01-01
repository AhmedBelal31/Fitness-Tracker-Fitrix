import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/dark_theme_variant.dart';

class DarkVariantOptionTile extends StatelessWidget {
  final DarkThemeVariant variant;
  final bool isSelected;
  final int index;
  final VoidCallback onTap;

  const DarkVariantOptionTile({
    super.key,
    required this.variant,
    required this.isSelected,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 80)),
      curve: Curves.easeOut,
      builder: (_, value, child) => Transform.translate(
        offset: Offset(15 * (1 - value), 0),
        child: Opacity(opacity: value, child: child),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: ColorsManager.getCardBackground(context),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: isSelected ? primaryGreen : ColorsManager.darkBorder,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: variant.gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Icon(
                  variant.icon,
                  color: ColorsManager.white,
                  size: 24.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      variant.getName(languageCode),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? primaryGreen
                            : ColorsManager.getPrimaryText(context),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      variant.getDescription(languageCode),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: ColorsManager.getSecondaryText(context),
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedScale(
                scale: isSelected ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  Icons.check_circle,
                  color: primaryGreen,
                  size: 24.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
