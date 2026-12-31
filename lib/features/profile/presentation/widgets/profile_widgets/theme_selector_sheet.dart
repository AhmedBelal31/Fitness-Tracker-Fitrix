import 'package:fitrix/core/theming/cubit/theme_cubit.dart';
import 'package:fitrix/core/theming/cubit/theme_state.dart';
import 'package:fitrix/core/theming/dark_theme_variant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'theme_selector/theme_cat_animation_overlay.dart';
import 'theme_selector/theme_selector_done_button.dart';
import 'theme_selector/theme_selector_header.dart';
import 'theme_selector/theme_selector_options_list.dart';

class ThemeSelectorSheet extends StatefulWidget {
  const ThemeSelectorSheet({super.key});

  @override
  State<ThemeSelectorSheet> createState() => _ThemeSelectorSheetState();
}

class _ThemeSelectorSheetState extends State<ThemeSelectorSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<Offset> _slideAnimation;
  bool _showCatAnimation = false;
  bool _showDarkVariants = false;
  String _catGifPath = '';
  String _animationText = '';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerCatOverlay({required String gifPath, required String text}) {
    setState(() {
      _showCatAnimation = true;
      _catGifPath = gifPath;
      _animationText = text;
    });
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _showCatAnimation = false);
    });
  }

  void _handleThemeChange(AppThemeMode themeMode) {
    final themeCubit = context.read<ThemeCubit>();
    final currentMode = themeCubit.state.appThemeMode;
    themeCubit.setTheme(themeMode);
    setState(() => _showDarkVariants = themeMode == AppThemeMode.dark);

    if (themeMode == AppThemeMode.dark && currentMode != AppThemeMode.dark) {
      _triggerCatOverlay(
        gifPath: 'assets/images/cats_turn_off_light.gif',
        text: '🌙 Switching to Dark Mode...',
      );
    } else if (themeMode == AppThemeMode.light &&
        currentMode != AppThemeMode.light) {
      _triggerCatOverlay(
        gifPath: 'assets/images/cat_turn_on_ligh.gif',
        text: '☀️ Switching to Light Mode...',
      );
    }
  }

  void _handleDarkVariantChange(DarkThemeVariant variant) {
    context.read<ThemeCubit>().setDarkThemeVariant(variant);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              margin: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 100.h,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ThemeSelectorHeader(),
                  Flexible(
                    child: SingleChildScrollView(
                      child: ThemeSelectorOptionsList(
                        showDarkVariants: _showDarkVariants,
                        onThemeSelected: _handleThemeChange,
                        onDarkVariantSelected: _handleDarkVariantChange,
                      ),
                    ),
                  ),
                  ThemeSelectorDoneButton(
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_showCatAnimation)
          ThemeCatAnimationOverlay(gifPath: _catGifPath, text: _animationText),
      ],
    );
  }
}
