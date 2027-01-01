import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TraineeCardMenu extends StatelessWidget {
  final VoidCallback onView;
  final VoidCallback onAssignWorkout;
  final VoidCallback onRemove;

  const TraineeCardMenu({
    super.key,
    required this.onView,
    required this.onAssignWorkout,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert,
        color: ColorsManager.getSecondaryText(context),
      ),
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'view',
          child: Row(
            children: [
              const Icon(Icons.visibility),
              SizedBox(width: 8.w),
              Text(s.view_details),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'workout',
          child: Row(
            children: [
              const Icon(Icons.add_circle_outline),
              SizedBox(width: 8.w),
              Text(s.assign_workout),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'remove',
          child: Row(
            children: [
              const Icon(Icons.delete, color: ColorsManager.error),
              SizedBox(width: 8.w),
              Text(
                s.remove,
                style: const TextStyle(color: ColorsManager.error),
              ),
            ],
          ),
        ),
      ],
      onSelected: (value) {
        switch (value) {
          case 'view':
            onView();
            break;
          case 'workout':
            onAssignWorkout();
            break;
          case 'remove':
            onRemove();
            break;
        }
      },
    );
  }
}
