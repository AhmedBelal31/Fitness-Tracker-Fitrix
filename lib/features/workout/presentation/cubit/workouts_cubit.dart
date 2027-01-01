import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../data/workout_session_model.dart';
import '../../domain/repositories/workout_repository.dart';
import 'workouts_state.dart';

class WorkoutsCubit extends Cubit<WorkoutsState>
    with SafeEmitMixin<WorkoutsState> {
  final WorkoutRepository repository;
  WorkoutSessionModel? _currentSession;

  WorkoutsCubit({required this.repository}) : super(WorkoutsInitial());

  Future<void> createWorkoutSession({
    required DateTime date,
    String? notes,
  }) async {
    safeEmit(WorkoutsLoading());
    final result = await repository.createSession(date: date, notes: notes);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (sessionId) async {
        await loadSessionById(sessionId);
        if (isClosed) return;
        await loadWorkoutHistory();
      },
    );
  }

  Future<void> loadWorkoutHistory({
    int pageSize = 20,
    int pageNumber = 1,
    DateTime? toDate,
  }) async {
    final requestId = nextRequestId();
    safeEmit(WorkoutsLoading());

    final result = await repository.getWorkoutHistory(
      pageSize: pageSize,
      pageNumber: pageNumber,
      toDate: toDate,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(WorkoutsError(failure.errorMessage));
    }, (sessions) => safeEmit(WorkoutHistoryLoaded(sessions)));
  }

  Future<void> loadSessionById(String sessionId) async {
    final requestId = nextRequestId();
    safeEmit(WorkoutsLoading());

    final result = await repository.getSessionById(sessionId);
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (session) {
        _currentSession = session;
        safeEmit(WorkoutSessionLoaded(session));
      },
    );
  }

  Future<void> addExerciseToWorkout({
    required String sessionId,
    String? exerciseId,
    String? customExerciseId,
  }) async {
    safeEmit(
      _currentSession != null
          ? WorkoutsUpdating(_currentSession!)
          : WorkoutsLoading(),
    );

    final result = await repository.addExerciseToWorkout(
      sessionId: sessionId,
      exerciseId: exerciseId,
      customExerciseId: customExerciseId,
    );
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (workoutExercise) async {
        safeEmit(ExerciseAddedToWorkout(workoutExercise));
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (!isClosed) await loadSessionById(sessionId);
      },
    );
  }

  Future<void> startWorkoutSession(String sessionId) async {
    final result = await repository.startWorkoutSession(sessionId);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (_) async {
        final sessionResult = await repository.getSessionById(sessionId);
        if (isClosed) return;
        sessionResult.fold(
          (failure) {
            if (failure is CancelledFailure) return;
            safeEmit(WorkoutsError(failure.errorMessage));
          },
          (session) {
            _currentSession = session;
            safeEmit(WorkoutSessionStarted(session));
          },
        );
      },
    );
  }

  Future<void> completeWorkoutSession(String sessionId, String? notes) async {
    final result = await repository.completeWorkoutSession(sessionId, notes);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (_) async {
        safeEmit(WorkoutSessionCompleted());
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (isClosed) return;
        await loadSessionById(sessionId);
        if (isClosed) return;
        await loadWorkoutHistory();
      },
    );
  }

  Future<void> addSetToExercise({
    required String sessionId,
    required String exerciseId,
    required int reps,
    required double weightKg,
    int? restTimeSeconds,
    String? notes,
    required int setNumber,
  }) async {
    safeEmit(
      _currentSession != null
          ? WorkoutsUpdating(_currentSession!)
          : WorkoutsLoading(),
    );

    final result = await repository.addSetToExercise(
      sessionId: sessionId,
      exerciseId: exerciseId,
      reps: reps,
      weightKg: weightKg,
      restTimeSeconds: restTimeSeconds,
      notes: notes,
      setNumber: setNumber,
    );
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (exerciseSet) async {
        safeEmit(SetAddedToExercise(exerciseSet));
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (isClosed) return;
        final sessionResult = await repository.getSessionById(sessionId);
        if (isClosed) return;
        sessionResult.fold(
          (failure) {
            if (failure is CancelledFailure) return;
            safeEmit(WorkoutsError(failure.errorMessage));
          },
          (session) {
            _currentSession = session;
            safeEmit(WorkoutSessionLoaded(session));
          },
        );
      },
    );
  }

  Future<void> updateExerciseSet({
    required String sessionId,
    required String exerciseId,
    required String setId,
    required int setNumber,
    required int reps,
    required double weightKg,
    int? restTimeSeconds,
    String? notes,
    bool? isCompleted,
    bool? isPersonalRecord,
  }) async {
    safeEmit(
      _currentSession != null
          ? WorkoutsUpdating(_currentSession!)
          : WorkoutsLoading(),
    );

    final result = await repository.updateExerciseSet(
      sessionId: sessionId,
      exerciseId: exerciseId,
      setId: setId,
      setNumber: setNumber,
      reps: reps,
      weightKg: weightKg,
      restTimeSeconds: restTimeSeconds,
      notes: notes,
      isCompleted: isCompleted,
      isPersonalRecord: isPersonalRecord,
    );
    if (isClosed) return;

    await result.fold(
      (failure) async {
        if (failure is CancelledFailure) return;
        safeEmit(WorkoutsError(failure.errorMessage));
      },
      (_) async {
        safeEmit(SetUpdated());
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (isClosed) return;
        final sessionResult = await repository.getSessionById(sessionId);
        if (isClosed) return;
        sessionResult.fold(
          (failure) {
            if (failure is CancelledFailure) return;
            safeEmit(WorkoutsError(failure.errorMessage));
          },
          (session) {
            _currentSession = session;
            safeEmit(WorkoutSessionLoaded(session));
          },
        );
      },
    );
  }

  Future<void> createWorkoutSessionForTrainee({
    required String traineeId,
    required DateTime date,
    String? notes,
  }) async {
    safeEmit(WorkoutsLoading());
    final result = await repository.createSessionForTrainee(
      traineeId: traineeId,
      date: date,
      notes: notes,
    );
    if (isClosed) return;

    await result.fold((failure) async {
      if (failure is CancelledFailure) return;
      safeEmit(WorkoutsError(failure.errorMessage));
    }, (sessionId) => loadSessionById(sessionId));
  }

  Future<void> loadWorkoutHistoryForTrainee({
    required String traineeId,
    int pageSize = 20,
    int pageNumber = 1,
  }) async {
    final requestId = nextRequestId();
    safeEmit(WorkoutsLoading());

    final result = await repository.getWorkoutHistoryForTrainee(
      traineeId: traineeId,
      pageSize: pageSize,
      pageNumber: pageNumber,
    );
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(WorkoutsError(failure.errorMessage));
    }, (sessions) => safeEmit(WorkoutHistoryLoaded(sessions)));
  }
}
