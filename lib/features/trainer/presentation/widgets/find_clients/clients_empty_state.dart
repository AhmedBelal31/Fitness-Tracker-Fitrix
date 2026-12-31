import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ClientsEmptyState extends StatelessWidget {
  final bool hasSearchTerm;

  const ClientsEmptyState({super.key, required this.hasSearchTerm});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final secondaryText = ColorsManager.getSecondaryText(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasSearchTerm ? Icons.search_off : Icons.search,
            size: 64.sp,
            color: secondaryText,
          ),
          SizedBox(height: 16.h),
          Text(
            hasSearchTerm ? s.no_users_found : s.start_searching_clients,
            style: TextStyle(fontSize: 16.sp, color: secondaryText),
          ),
        ],
      ),
    );
  }
}
