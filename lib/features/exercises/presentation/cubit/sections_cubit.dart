import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/repositories/exercise_repository.dart';
import 'sections_state.dart';

class SectionsCubit extends Cubit<SectionsState>
    with SafeEmitMixin<SectionsState> {
  final ExerciseRepository _repository;

  SectionsCubit(this._repository) : super(SectionsInitial());

  Future<void> loadSections() async {
    final requestId = nextRequestId();
    safeEmit(SectionsLoading());

    final result = await _repository.getSections();
    if (!isCurrentRequest(requestId)) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(SectionsError(failure.errorMessage));
    }, (sections) => safeEmit(SectionsLoaded(sections)));
  }
}
