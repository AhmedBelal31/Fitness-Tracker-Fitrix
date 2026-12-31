import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../theming/app_colors.dart';

//
//
//   State<AppDropdownField> createState() => _AppDropdownFieldState();
//
// class _AppDropdownFieldState extends State<AppDropdownField> {
//   bool _isOpen = false;
//
//           widget.isRequired ? '${widget.label} *' : widget.label,
//                 ? [
//                 : [],
//               widget.hintText,
//                   item,
//             }).toList(),
//                 Icons.arrow_drop_down,
class AppDropdownField extends StatefulWidget {
  final String label;
  final String hintText;
  final String? value;
  final List<String> items;
  final bool enabled;
  final bool isRequired;
  final ValueChanged<String?> onChanged;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.hintText,
    required this.value,
    required this.items,
    required this.onChanged,
    this.enabled = true,
    this.isRequired = false,
  });

  @override
  State<AppDropdownField> createState() => _AppDropdownFieldState();
}

class _AppDropdownFieldState extends State<AppDropdownField> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
            if (widget.isRequired) ...[
              SizedBox(width: 4.w),
              Text(
                '*',
                style: TextStyle(
                  fontSize: 16,
                  color: ColorsManager.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: 8.h),
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: _isOpen
                ? [
                    BoxShadow(
                      color: ColorsManager.getPrimaryGreen(
                        context,
                      ).withValues(alpha: 0.2),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: DropdownButtonFormField<String>(
            initialValue: widget.value,
            hint: Text(
              widget.hintText,
              style: TextStyle(
                fontSize: 14,
                color: ColorsManager.getSecondaryText(
                  context,
                ).withValues(alpha: 0.6),
              ),
            ),
            items: widget.items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  item,
                  style: TextStyle(
                    fontSize: 14,
                    color: ColorsManager.getPrimaryText(context),
                  ),
                ),
              );
            }).toList(),
            onChanged: widget.enabled ? widget.onChanged : null,
            decoration: InputDecoration(
              filled: true,
              fillColor: isDark
                  ? ColorsManager.darkInputBackground
                  : ColorsManager.lightInputBackground,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 16.h,
              ),
            ),
            dropdownColor: Theme.of(context).cardTheme.color,
            icon: AnimatedRotation(
              turns: _isOpen ? 0.5 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Icon(
                Icons.arrow_drop_down,
                color: ColorsManager.getPrimaryText(context),
              ),
            ),
            style: TextStyle(
              fontSize: 14,
              color: ColorsManager.getPrimaryText(context),
            ),
            onTap: () => setState(() => _isOpen = true),
          ),
        ),
      ],
    );
  }
}
