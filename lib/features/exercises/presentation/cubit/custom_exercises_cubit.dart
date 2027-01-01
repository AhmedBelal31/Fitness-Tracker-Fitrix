import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/custom_exercise_request.dart';
import '../../data/models/exercise_model.dart';
import '../../domain/repositories/exercise_repository.dart';
import 'custom_exercises_state.dart';

class CustomExercisesCubit extends Cubit<CustomExercisesState>
    with SafeEmitMixin<CustomExercisesState> {
  final ExerciseRepository _repository;

  CustomExercisesCubit(this._repository) : super(CustomExercisesInitial());

  Future<void> loadCustomExercises({String? difficulty}) async {
    final requestId = nextRequestId();
    safeEmit(CustomExercisesLoading());

    final result = await _repository.getCustomExercises(difficulty: difficulty);
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(CustomExercisesError(failure.errorMessage));
    }, (exercises) => safeEmit(CustomExercisesLoaded(exercises)));
  }

  Future<void> createCustomExercise(CreateCustomExerciseRequest request) async {
    if (state is CustomExercisesCreating) return;
    safeEmit(CustomExercisesCreating());

    final result = await _repository.createCustomExercise(request);
    if (isClosed) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(CustomExercisesError(failure.errorMessage));
      },
      (exercise) {
        safeEmit(CustomExerciseCreated(exercise));
        loadCustomExercises();
      },
    );
  }

  Future<void> updateCustomExercise({
    required String exerciseId,
    required String sectionId,
    required UpdateCustomExerciseRequest request,
  }) async {
    final result = await _repository.updateCustomExercise(
      exerciseId,
      sectionId,
      request,
    );
    if (isClosed) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(CustomExercisesError(failure.errorMessage));
    }, (_) => loadCustomExercises());
  }

  Future<void> deleteCustomExercise(String exerciseId) async {
    List<ExerciseModel> currentExercises = [];
    if (state is CustomExercisesLoaded) {
      currentExercises = (state as CustomExercisesLoaded).exercises;
      safeEmit(CustomExercisesDeleting(currentExercises));
    } else if (state is CustomExercisesError) {
      currentExercises = (state as CustomExercisesError).exercises ?? [];
      safeEmit(CustomExercisesDeleting(currentExercises));
    }

    final result = await _repository.deleteCustomExercise(exerciseId);
    if (isClosed) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(
        CustomExercisesError(failure.errorMessage, exercises: currentExercises),
      );
    }, (_) => loadCustomExercises());
  }
}
