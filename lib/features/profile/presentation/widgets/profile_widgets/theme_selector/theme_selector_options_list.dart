import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/cubit/theme_cubit.dart';
import 'package:fitrix/core/theming/cubit/theme_state.dart';
import 'package:fitrix/core/theming/dark_theme_variant.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../dark_variant_option_tile.dart';
import '../theme_option_tile.dart';

class ThemeSelectorOptionsList extends StatelessWidget {
  final bool showDarkVariants;
  final ValueChanged<AppThemeMode> onThemeSelected;
  final ValueChanged<DarkThemeVariant> onDarkVariantSelected;

  const ThemeSelectorOptionsList({
    super.key,
    required this.showDarkVariants,
    required this.onThemeSelected,
    required this.onDarkVariantSelected,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              ThemeOptionTile(
                icon: Icons.light_mode,
                title: s.light_theme,
                description: s.light_theme_desc,
                isSelected: state.appThemeMode == AppThemeMode.light,
                gradient: LinearGradient(
                  colors: [Colors.orange.shade300, Colors.yellow.shade400],
                ),
                index: 0,
                onTap: () => onThemeSelected(AppThemeMode.light),
              ),
              SizedBox(height: 12.h),
              ThemeOptionTile(
                icon: Icons.dark_mode,
                title: s.dark_theme,
                description: s.dark_theme_desc,
                isSelected: state.appThemeMode == AppThemeMode.dark,
                gradient: LinearGradient(
                  colors: [Colors.indigo.shade400, Colors.purple.shade600],
                ),
                index: 1,
                onTap: () => onThemeSelected(AppThemeMode.dark),
              ),
              SizedBox(height: 12.h),
              ThemeOptionTile(
                icon: Icons.brightness_auto,
                title: s.system_theme,
                description: s.system_theme_desc,
                isSelected: state.appThemeMode == AppThemeMode.system,
                gradient: const LinearGradient(
                  colors: [
                    ColorsManager.primaryGreen,
                    ColorsManager.secondaryGreen,
                  ],
                ),
                index: 2,
                onTap: () => onThemeSelected(AppThemeMode.system),
              ),
              if (showDarkVariants ||
                  state.appThemeMode == AppThemeMode.dark) ...[
                SizedBox(height: 24.h),
                Divider(
                  color: ColorsManager.getBorderColor(context),
                  thickness: 1,
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Icon(
                      Icons.color_lens,
                      color: ColorsManager.getPrimaryGreen(context),
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Dark Theme Style',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ColorsManager.getPrimaryText(context),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                ...DarkThemeVariant.values.asMap().entries.map((entry) {
                  final variant = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: DarkVariantOptionTile(
                      variant: variant,
                      isSelected: state.darkThemeVariant == variant,
                      index: entry.key,
                      onTap: () => onDarkVariantSelected(variant),
                    ),
                  );
                }),
              ],
              SizedBox(height: 16.h),
            ],
          ),
        );
      },
    );
  }
}
