import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/features/trainer/data/models/user_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../user_search_card.dart';

class ClientsSearchList extends StatelessWidget {
  final ScrollController scrollController;
  final List<UserDto> users;
  final bool isLoading;
  final Future<void> Function() onRefresh;
  final ValueChanged<UserDto> onSendRequest;

  const ClientsSearchList({
    super.key,
    required this.scrollController,
    required this.users,
    required this.isLoading,
    required this.onRefresh,
    required this.onSendRequest,
  });

  @override
  Widget build(BuildContext context) {
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: primaryGreen,
      child: ListView.builder(
        controller: scrollController,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
        itemCount: users.length + (isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == users.length) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(16.h),
                child: CircularProgressIndicator(color: primaryGreen),
              ),
            );
          }

          final user = users[index];
          return UserSearchCard(
            user: user,
            onSendRequest: () => onSendRequest(user),
          );
        },
      ),
    );
  }
}
