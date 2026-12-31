import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/animated_item.dart';
import '../widgets/contact_support/support_contact_card.dart';
import '../widgets/contact_support/support_faq_section.dart';
import '../widgets/contact_support/support_header_card.dart';

class ContactSupportScreen extends StatefulWidget {
  const ContactSupportScreen({super.key});

  @override
  State<ContactSupportScreen> createState() => _ContactSupportScreenState();
}

class _ContactSupportScreenState extends State<ContactSupportScreen>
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

  Future<void> _launch(
    Uri uri, {
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    try {
      if (await canLaunchUrl(uri)) await launchUrl(uri, mode: mode);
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
          s.contactSupportTitle,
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
            Align(
              alignment: Alignment.center,
              child: AnimatedItem(
                controller: _controller,
                index: 0,
                child: const SupportHeaderCard(),
              ),
            ),
            SizedBox(height: 32.h),
            AnimatedItem(
              controller: _controller,
              index: 1,
              child: SupportContactCard(
                icon: Icons.email,
                title: s.email,
                subtitle: 'appfitrix@gmail.com',
                buttonText: s.sendEmail,
                onTap: () => _launch(
                  Uri(
                    scheme: 'mailto',
                    path: 'appfitrix@gmail.com',
                    query: 'subject=Fitrix Support Request',
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            AnimatedItem(
              controller: _controller,
              index: 2,
              child: SupportContactCard(
                icon: Icons.phone,
                title: s.callUs,
                subtitle: '+20 106 831 8382',
                buttonText: s.callUs,
                onTap: () => _launch(Uri(scheme: 'tel', path: '+201068318382')),
              ),
            ),
            SizedBox(height: 16.h),
            AnimatedItem(
              controller: _controller,
              index: 3,
              child: SupportContactCard(
                icon: Icons.chat,
                title: s.whatsapp,
                subtitle: '+20 106 831 8382',
                buttonText: s.sendMessage,
                onTap: () => _launch(
                  Uri.parse('https://wa.me/+201068318382'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            AnimatedItem(
              controller: _controller,
              index: 4,
              child: const SupportFaqSection(),
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
