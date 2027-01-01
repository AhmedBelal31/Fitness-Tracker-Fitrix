import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/about/about_action_buttons.dart';
import '../widgets/about/about_app_logo.dart';
import '../widgets/about/about_description_card.dart';
import '../widgets/about/about_info_card.dart';
import '../widgets/animated_item.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _rateApp() async {
    final uri = Uri.parse(
      'https://play.google.com/store/apps/details?id=com.fitrix.app',
    );
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      AppLogger.d('Error: $e');
    }
  }

  Future<void> _shareApp(S s) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          text:
              '${s.appDescription}\n\nDownload Fitrix now:\nhttps://fitrix.com/download',
          subject: 'Check out Fitrix!',
        ),
      );
    } catch (e) {
      AppLogger.d('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.aboutTitle,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: ColorsManager.getPrimaryText(context),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            AnimatedItem(
              controller: _controller,
              index: 0,
              child: const AboutAppLogo(),
            ),
            SizedBox(height: 24.h),
            AnimatedItem(
              controller: _controller,
              index: 1,
              child: Text(
                'Fitrix',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.getPrimaryText(context),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            AnimatedItem(
              controller: _controller,
              index: 2,
              child: Text(
                s.personalFitnessCompanion,
                style: TextStyle(
                  fontSize: 16,
                  color: ColorsManager.getSecondaryText(context),
                ),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 32.h),
            AnimatedItem(
              controller: _controller,
              index: 3,
              child: const AboutInfoCard(),
            ),
            SizedBox(height: 48.h),
            AnimatedItem(
              controller: _controller,
              index: 5,
              child: AboutActionButtons(
                onRateApp: _rateApp,
                onShareApp: () => _shareApp(s),
              ),
            ),
            SizedBox(height: 32.h),
            AnimatedItem(
              controller: _controller,
              index: 6,
              child: const AboutDescriptionCard(),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
