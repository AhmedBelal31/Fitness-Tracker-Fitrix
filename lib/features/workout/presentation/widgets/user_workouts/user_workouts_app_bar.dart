import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';

import 'user_workouts_search_bar.dart';

class UserWorkoutsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final bool isSearching;
  final bool showBackButton;
  final TextEditingController searchController;
  final DateTime? searchDate;
  final VoidCallback onToggleSearch;
  final VoidCallback onSelectSearchDate;
  final VoidCallback onClearSearchDate;
  final VoidCallback onOpenFilter;

  const UserWorkoutsAppBar({
    super.key,
    required this.isSearching,
    required this.showBackButton,
    required this.searchController,
    required this.searchDate,
    required this.onToggleSearch,
    required this.onSelectSearchDate,
    required this.onClearSearchDate,
    required this.onOpenFilter,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);
    final primaryText = ColorsManager.getPrimaryText(context);

    return AppBar(
      title: isSearching
          ? UserWorkoutsSearchField(
              controller: searchController,
              searchDate: searchDate,
              onTap: onSelectSearchDate,
            )
          : Text(
              S.of(context).my_workouts,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primaryText,
              ),
            ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(color: primaryText),
      leading: isSearching
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: onToggleSearch,
            )
          : null,
      automaticallyImplyLeading: showBackButton,
      actions: [
        if (!isSearching) ...[
          IconButton(
            icon: Icon(Icons.search, color: primaryGreen),
            onPressed: onToggleSearch,
          ),
          IconButton(
            icon: Icon(Icons.filter_list, color: primaryGreen),
            onPressed: onOpenFilter,
          ),
        ] else if (searchDate != null)
          IconButton(
            icon: const Icon(Icons.clear, color: ColorsManager.error),
            onPressed: onClearSearchDate,
          ),
      ],
    );
  }
}
