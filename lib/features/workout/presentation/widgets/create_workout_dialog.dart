import 'package:fitrix/core/theming/app_colors.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'create_workout_dialog/workout_dialog_actions.dart';
import 'create_workout_dialog/workout_dialog_date_helper.dart';
import 'create_workout_dialog/workout_dialog_date_selector.dart';
import 'create_workout_dialog/workout_dialog_header.dart';
import 'create_workout_dialog/workout_dialog_notes_field.dart';

class CreateWorkoutDialog extends StatefulWidget {
  final Function(DateTime date, String? notes) onConfirm;

  const CreateWorkoutDialog({super.key, required this.onConfirm});

  @override
  State<CreateWorkoutDialog> createState() => _CreateWorkoutDialogState();
}

class _CreateWorkoutDialogState extends State<CreateWorkoutDialog>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  final TextEditingController _notesController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  bool _showAdvancedOptions = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    )..forward();
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  @override
  void dispose() {
    _controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _closeDialog() async {
    await _controller.reverse();
    if (mounted) Navigator.pop(context);
  }

  Future<void> _confirmAndClose() async {
    final notes = _notesController.text.trim();
    await _controller.reverse();
    if (!mounted) return;
    Navigator.pop(context);
    widget.onConfirm(_selectedDate, notes.isEmpty ? null : notes);
  }

  Future<void> _selectDate() async {
    final pickedDate = await pickCreateWorkoutDate(context, _selectedDate);
    if (pickedDate != null && mounted) {
      setState(() => _selectedDate = pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryGreen = ColorsManager.getPrimaryGreen(context);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Container(
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const WorkoutDialogHeader(),
                    SizedBox(height: 24.h),
                    WorkoutDialogDateSelector(
                      selectedDate: _selectedDate,
                      onTap: _selectDate,
                    ),
                    SizedBox(height: 16.h),
                    InkWell(
                      onTap: () => setState(
                        () => _showAdvancedOptions = !_showAdvancedOptions,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            s.add_notes,
                            style: TextStyle(
                              fontSize: 12,
                              color: primaryGreen,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: 4.w),
                          AnimatedRotation(
                            turns: _showAdvancedOptions ? 0.5 : 0,
                            duration: const Duration(milliseconds: 300),
                            child: Icon(
                              Icons.keyboard_arrow_down,
                              color: primaryGreen,
                              size: 20.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      child: _showAdvancedOptions
                          ? Padding(
                              padding: EdgeInsets.only(top: 16.h),
                              child: WorkoutDialogNotesField(
                                controller: _notesController,
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    SizedBox(height: 24.h),
                    WorkoutDialogActions(
                      onCancel: _closeDialog,
                      onConfirm: _confirmAndClose,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
