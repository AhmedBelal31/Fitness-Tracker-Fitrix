import 'package:fitrix/core/common_ui/widgets/custom_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../../../workout/presentation/cubit/workouts_cubit.dart';
import '../../../workout/presentation/cubit/workouts_state.dart';
import '../../data/models/trainee_data.dart';
import '../widgets/create_workout/client_workout_info_card.dart';
import '../widgets/create_workout/create_workout_submit_button.dart';
import '../widgets/create_workout/workout_date_picker.dart';
import '../widgets/create_workout/workout_date_selector_card.dart';
import '../widgets/create_workout/workout_notes_field.dart';

class CreateWorkoutForClientScreen extends StatefulWidget {
  final TraineeData trainee;

  const CreateWorkoutForClientScreen({super.key, required this.trainee});

  @override
  State<CreateWorkoutForClientScreen> createState() =>
      _CreateWorkoutForClientScreenState();
}

class _CreateWorkoutForClientScreenState
    extends State<CreateWorkoutForClientScreen> {
  final _formKey = GlobalKey<FormState>();
  final _notesController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final pickedDate = await pickWorkoutDate(context, _selectedDate);
    if (pickedDate != null && mounted) {
      setState(() => _selectedDate = pickedDate);
    }
  }

  Future<void> _createWorkout() async {
    if (!_formKey.currentState!.validate()) return;
    final notes = _notesController.text.trim();
    await context.read<WorkoutsCubit>().createWorkoutSessionForTrainee(
      traineeId: widget.trainee.id,
      date: _selectedDate,
      notes: notes.isEmpty ? null : notes,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final labelStyle = TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.bold,
      color: ColorsManager.getPrimaryText(context),
    );

    return BlocListener<WorkoutsCubit, WorkoutsState>(
      listener: (context, state) {
        if (state is WorkoutSessionLoaded) {
          showSuccessSnackBar(
            context: context,
            message: s.workout_created_successfully,
          );
          Navigator.pop(context);
          Future.delayed(const Duration(milliseconds: 300), () {
            if (context.mounted) {
              Navigator.pushNamed(
                context,
                Routes.workoutDetails,
                arguments: state.session.id,
              );
            }
          });
        } else if (state is WorkoutsError) {
          showFailureSnackBar(context: context, message: s.error);
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: ColorsManager.getSecondaryGreen(context),
          title: Text(s.create_workout_for_client),
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClientWorkoutInfoCard(trainee: widget.trainee),
                SizedBox(height: 24.h),
                Text(s.workout_date, style: labelStyle),
                SizedBox(height: 8.h),
                WorkoutDateSelectorCard(
                  selectedDate: _selectedDate,
                  onTap: _selectDate,
                ),
                SizedBox(height: 24.h),
                Text(s.notes_optional, style: labelStyle),
                SizedBox(height: 8.h),
                WorkoutNotesField(controller: _notesController),
                SizedBox(height: 32.h),
                CreateWorkoutSubmitButton(onPressed: _createWorkout),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
