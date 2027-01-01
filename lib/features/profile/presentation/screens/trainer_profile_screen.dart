import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/core/theming/styles.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/profile_widgets/delete_account_button.dart';
import '../widgets/trainer_profile/trainer_info_card.dart';
import '../widgets/trainer_profile/trainer_link_card.dart';
import '../widgets/trainer_profile/trainer_logout_dialog.dart';
import '../widgets/trainer_profile/trainer_profile_header.dart';
import '../widgets/trainer_profile/trainer_stats_card.dart';

class TrainerProfileScreen extends StatelessWidget {
  const TrainerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: ColorsManager.scaffoldBackground,
      appBar: AppBar(
        title: Text(s.profile, style: TextStyles.headline2),
        backgroundColor: ColorsManager.scaffoldBackground,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: ColorsManager.primaryGreen),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.w),
        child: Column(
          children: [
            const TrainerProfileHeader(),
            SizedBox(height: 32.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Trainer Stats', style: TextStyles.subtitle1),
            ),
            SizedBox(height: 12.h),
            const TrainerStatsCard(),
            SizedBox(height: 24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(s.personal_information, style: TextStyles.subtitle1),
            ),
            SizedBox(height: 12.h),
            const TrainerInfoCard(),
            SizedBox(height: 24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(s.app_settings, style: TextStyles.subtitle1),
            ),
            SizedBox(height: 12.h),
            TrainerLinkCard(
              items: [
                TrainerLinkItem(
                  icon: Icons.language,
                  title: s.languages,
                  onTap: () {},
                ),
                TrainerLinkItem(
                  icon: Icons.notifications,
                  title: s.notifications,
                  onTap: () {},
                ),
                TrainerLinkItem(
                  icon: Icons.dark_mode,
                  title: s.theme,
                  onTap: () {},
                ),
                TrainerLinkItem(
                  icon: Icons.lock,
                  title: s.change_your_password,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(s.help_support, style: TextStyles.subtitle1),
            ),
            SizedBox(height: 12.h),
            TrainerLinkCard(
              items: [
                TrainerLinkItem(
                  icon: Icons.privacy_tip,
                  title: s.privacy_policy,
                  onTap: () {},
                ),
                TrainerLinkItem(
                  icon: Icons.description,
                  title: s.terms_conditions,
                  onTap: () {},
                ),
                TrainerLinkItem(
                  icon: Icons.help,
                  title: s.contact_support,
                  onTap: () {},
                ),
                TrainerLinkItem(icon: Icons.info, title: s.about, onTap: () {}),
              ],
            ),
            SizedBox(height: 24.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => showTrainerLogoutDialog(context),
                icon: const Icon(Icons.logout),
                label: Text(s.logout),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ColorsManager.error,
                  side: const BorderSide(color: ColorsManager.error, width: 2),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
              ),
            ),
            SizedBox(height: 8.h),
            const DeleteAccountButton(),
            SizedBox(height: 12.h),
            Text('${s.version} 1.0.0', style: TextStyles.bodySmall),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
