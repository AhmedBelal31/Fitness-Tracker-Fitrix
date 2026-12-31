import 'dart:io';

import 'package:fitrix/core/enums/difficulty_level.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/custom_exercise_request.dart';
import '../cubit/custom_exercises_cubit.dart';
import '../cubit/custom_exercises_state.dart';
import '../widgets/create_custom_exercise/custom_exercise_form.dart';
import '../widgets/create_custom_exercise/custom_exercise_header.dart';

class CreateCustomExerciseScreen extends StatefulWidget {
  final String sectionId;

  const CreateCustomExerciseScreen({super.key, required this.sectionId});

  @override
  State<CreateCustomExerciseScreen> createState() =>
      _CreateCustomExerciseScreenState();
}

class _CreateCustomExerciseScreenState
    extends State<CreateCustomExerciseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _customEquipmentController = TextEditingController();

  DifficultyLevel? _selectedDifficulty;
  String? _selectedEquipment;
  File? _selectedImage;
  bool _isCustomEquipment = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _instructionsController.dispose();
    _customEquipmentController.dispose();
    super.dispose();
  }

  String? get _finalEquipment {
    if (_isCustomEquipment) {
      final text = _customEquipmentController.text.trim();
      return text.isNotEmpty ? text : null;
    }
    return _selectedEquipment;
  }

  void _submitForm() {
    if (!_formKey.currentState!.validate()) return;
    final description = _descriptionController.text.trim();
    final instructions = _instructionsController.text.trim();
    final request = CreateCustomExerciseRequest(
      sectionId: widget.sectionId,
      name: _nameController.text.trim(),
      description: description.isNotEmpty ? description : null,
      instructions: instructions.isNotEmpty ? instructions : null,
      equipment: _finalEquipment,
      difficultyLevel: _selectedDifficulty?.displayName,
      imageFile: _selectedImage,
    );
    context.read<CustomExercisesCubit>().createCustomExercise(request);
  }

  void _handleStateChanges(BuildContext context, CustomExercisesState state) {
    if (state is CustomExerciseCreated) {
      Navigator.pop(context, true);
    } else if (state is CustomExercisesError && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocConsumer<CustomExercisesCubit, CustomExercisesState>(
        listener: _handleStateChanges,
        builder: (context, state) {
          return Column(
            children: [
              const CustomExerciseHeader(),
              Expanded(
                child: CustomExerciseForm(
                  formKey: _formKey,
                  nameController: _nameController,
                  descriptionController: _descriptionController,
                  instructionsController: _instructionsController,
                  customEquipmentController: _customEquipmentController,
                  selectedImage: _selectedImage,
                  selectedEquipment: _selectedEquipment,
                  isCustomEquipment: _isCustomEquipment,
                  selectedDifficulty: _selectedDifficulty,
                  isLoading: state is CustomExercisesCreating,
                  onImagePicked: (image) =>
                      setState(() => _selectedImage = image),
                  onEquipmentChanged: (value) {
                    setState(() {
                      _selectedEquipment = value;
                      _isCustomEquipment = value == s.other_custom;
                      if (!_isCustomEquipment) {
                        _customEquipmentController.clear();
                      }
                    });
                  },
                  onDifficultyChanged: (value) =>
                      setState(() => _selectedDifficulty = value),
                  onSubmit: _submitForm,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
