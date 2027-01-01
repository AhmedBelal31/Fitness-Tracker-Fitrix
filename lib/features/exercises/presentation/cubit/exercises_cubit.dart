import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/models/exercise_model.dart';
import '../../domain/repositories/exercise_repository.dart';
import 'exercises_state.dart';

class ExercisesCubit extends Cubit<ExercisesState>
    with SafeEmitMixin<ExercisesState> {
  final ExerciseRepository _repository;

  ExercisesCubit(this._repository) : super(ExercisesInitial());

  Future<void> loadExercisesBySection({
    required String sectionId,
    String? searchTerm,
    String? difficulty,
  }) async {
    final requestId = nextRequestId();
    safeEmit(ExercisesLoading());

    final result = await _repository.getExercisesBySection(
      sectionId: sectionId,
      searchTerm: searchTerm,
      difficulty: difficulty,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(ExercisesError(failure.errorMessage));
    }, (exercises) => safeEmit(ExercisesLoaded(exercises)));
  }

  Future<ExerciseModel?> getExerciseById(String exerciseId) async {
    try {
      return await _repository.getExerciseById(exerciseId);
    } catch (_) {
      return null;
    }
  }

  Future<ExerciseModel?> getCustomExerciseById(String customExerciseId) async {
    try {
      return await _repository.getCustomExerciseById(customExerciseId);
    } catch (_) {
      return null;
    }
  }
}
