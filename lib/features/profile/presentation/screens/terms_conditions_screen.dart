import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/animated_item.dart';
import '../widgets/terms/terms_last_updated_banner.dart';
import '../widgets/terms/terms_section.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen>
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
    final sections = <Widget>[
      const TermsLastUpdatedBanner(),
      TermsSection(
        title: s.acceptanceOfTerms,
        content: s.acceptanceOfTermsText,
      ),
      TermsSection(
        title: s.userAccount,
        content: s.userAccountText,
        items: [
          s.maintainCredentialsItem,
          s.accountActivitiesItem,
          s.accurateInfoItem,
          s.updateInfoItem,
        ],
      ),
      TermsSection(
        title: s.acceptableUse,
        content: s.acceptableUseText,
        items: [
          s.inappropriateContentItem,
          s.harassUsersItem,
          s.unauthorizedAccessItem,
          s.commercialUseItem,
          s.violateLawsItem,
        ],
      ),
      TermsSection(
        title: s.healthDisclaimer,
        content: s.healthDisclaimerText,
        items: [
          s.notMedicalAdviceItem,
          s.consultProviderItem,
          s.useAtRiskItem,
          s.notLiableItem,
        ],
      ),
      TermsSection(
        title: s.intellectualProperty,
        content: s.intellectualPropertyText,
      ),
      TermsSection(title: s.termination, content: s.terminationText),
      TermsSection(title: s.changesToTerms, content: s.changesToTermsText),
      TermsSection(title: s.contactUsSection, content: s.legalContact),
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          s.termsConditionsTitle,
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
            for (var i = 0; i < sections.length; i++) ...[
              AnimatedItem(
                controller: _controller,
                index: i,
                child: sections[i],
              ),
              if (i == 0) SizedBox(height: 24.h),
            ],
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
