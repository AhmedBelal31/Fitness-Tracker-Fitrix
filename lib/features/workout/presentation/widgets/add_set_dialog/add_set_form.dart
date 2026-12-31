import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'add_set_dialog_actions.dart';
import 'add_set_dialog_header.dart';
import 'add_set_fields.dart';

typedef AddSetSubmitCallback =
    void Function({
      required int reps,
      required double weightKg,
      int? restTimeSeconds,
      String? notes,
    });

class AddSetForm extends StatefulWidget {
  final int setNumber;
  final int? initialReps;
  final double? initialWeight;
  final int? initialRestTime;
  final String? initialNotes;
  final bool isEdit;
  final bool isLoading;
  final AddSetSubmitCallback onSubmit;

  const AddSetForm({
    super.key,
    required this.setNumber,
    this.initialReps,
    this.initialWeight,
    this.initialRestTime,
    this.initialNotes,
    required this.isEdit,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  State<AddSetForm> createState() => _AddSetFormState();
}

class _AddSetFormState extends State<AddSetForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _repsController;
  late final TextEditingController _weightController;
  late final TextEditingController _restTimeController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _repsController = TextEditingController(
      text: widget.initialReps?.toString() ?? '',
    );
    _weightController = TextEditingController(
      text: widget.initialWeight?.toString() ?? '',
    );
    _restTimeController = TextEditingController(
      text: widget.initialRestTime?.toString() ?? '',
    );
    _notesController = TextEditingController(text: widget.initialNotes ?? '');
  }

  @override
  void dispose() {
    _repsController.dispose();
    _weightController.dispose();
    _restTimeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    widget.onSubmit(
      reps: int.parse(_repsController.text),
      weightKg: double.parse(_weightController.text),
      restTimeSeconds: _restTimeController.text.isNotEmpty
          ? int.parse(_restTimeController.text)
          : null,
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AddSetDialogHeader(
            isEdit: widget.isEdit,
            setNumber: widget.setNumber,
          ),
          SizedBox(height: 20.h),
          AddSetFields(
            repsController: _repsController,
            weightController: _weightController,
            restTimeController: _restTimeController,
            notesController: _notesController,
            enabled: !widget.isLoading,
          ),
          SizedBox(height: 24.h),
          AddSetDialogActions(
            isLoading: widget.isLoading,
            isEdit: widget.isEdit,
            onSubmit: _submit,
          ),
        ],
      ),
    );
  }
}
