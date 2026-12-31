import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'section_reorder/section_reorder_actions.dart';
import 'section_reorder/section_reorder_header.dart';
import 'section_reorder/section_reorder_item.dart';

class SectionReorderBottomSheet extends StatefulWidget {
  final List<String> currentOrder;
  final Function(List<String>) onReorder;

  const SectionReorderBottomSheet({
    super.key,
    required this.currentOrder,
    required this.onReorder,
  });

  @override
  State<SectionReorderBottomSheet> createState() =>
      _SectionReorderBottomSheetState();
}

class _SectionReorderBottomSheetState extends State<SectionReorderBottomSheet>
    with SingleTickerProviderStateMixin {
  late final List<String> _tempOrder;
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _tempOrder = List.from(widget.currentOrder);
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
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

    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 1),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut)),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        padding: EdgeInsets.only(
          top: 20.h,
          left: 20.w,
          right: 20.w,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SectionReorderHeader(),
            SizedBox(height: 24.h),
            Container(
              constraints: BoxConstraints(maxHeight: 0.5.sh),
              decoration: BoxDecoration(
                color: isDark
                    ? ColorsManager.darkInputBackground
                    : ColorsManager.lightInputBackground,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isDark
                      ? ColorsManager.darkBorder
                      : ColorsManager.lightBorder,
                ),
              ),
              child: ReorderableListView.builder(
                shrinkWrap: true,
                itemCount: _tempOrder.length,
                onReorderItem: (oldIndex, newIndex) {
                  setState(() {
                    final item = _tempOrder.removeAt(oldIndex);
                    _tempOrder.insert(newIndex, item);
                  });
                },
                itemBuilder: (_, index) => SectionReorderItem(
                  key: ValueKey(_tempOrder[index]),
                  section: _tempOrder[index],
                  index: index,
                ),
              ),
            ),
            SizedBox(height: 24.h),
            SectionReorderActions(
              onCancel: () => Navigator.pop(context),
              onSave: () {
                widget.onReorder(_tempOrder);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(s.section_order_saved),
                    backgroundColor: ColorsManager.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
