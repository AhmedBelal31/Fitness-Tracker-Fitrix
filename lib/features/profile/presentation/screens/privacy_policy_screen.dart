import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theming/app_colors.dart';
import '../widgets/animated_item.dart';
import '../widgets/privacy_policy/privacy_last_updated_badge.dart';
import '../widgets/privacy_policy/privacy_list_section.dart';
import '../widgets/privacy_policy/privacy_section.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen>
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

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.privacyPolicyTitle,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedItem(
              controller: _controller,
              index: 0,
              child: PrivacyLastUpdatedBadge(isDark: isDark),
            ),
            SizedBox(height: 24.h),
            AnimatedItem(
              controller: _controller,
              index: 1,
              child: PrivacySection(
                title: s.introduction,
                content: s.introductionText,
              ),
            ),
            AnimatedItem(
              controller: _controller,
              index: 2,
              child: PrivacyListSection(
                title: s.informationWeCollect,
                intro: s.informationWeCollectText,
                items: [
                  s.personalInformationItem,
                  s.profileInformationItem,
                  s.healthDataItem,
                  s.usageDataItem,
                ],
              ),
            ),
            AnimatedItem(
              controller: _controller,
              index: 3,
              child: PrivacyListSection(
                title: s.howWeUseInfo,
                intro: s.howWeUseInfoText,
                items: [
                  s.provideServicesItem,
                  s.personalizeExperienceItem,
                  s.trackProgressItem,
                  s.sendNotificationsItem,
                  s.improveServicesItem,
                ],
              ),
            ),
            AnimatedItem(
              controller: _controller,
              index: 4,
              child: PrivacySection(
                title: s.dataSecurity,
                content: s.dataSecurityText,
              ),
            ),
            AnimatedItem(
              controller: _controller,
              index: 5,
              child: PrivacyListSection(
                title: s.yourRights,
                intro: s.yourRightsText,
                items: [
                  s.accessDataItem,
                  s.correctDataItem,
                  s.deleteDataItem,
                  s.optOutItem,
                  s.exportDataItem,
                ],
              ),
            ),
            AnimatedItem(
              controller: _controller,
              index: 6,
              child: PrivacySection(
                title: s.contactUsSection,
                content: s.contactUsText,
              ),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
