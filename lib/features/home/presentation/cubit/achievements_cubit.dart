import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../core/networking/error/failures.dart';
import '../../domain/achievements_repository.dart';
import 'achievements_state.dart';

class AchievementsCubit extends Cubit<AchievementsState>
    with SafeEmitMixin<AchievementsState> {
  final AchievementsRepository _repository;

  AchievementsCubit(this._repository) : super(const AchievementsInitial());

  Future<void> loadAchievements() async {
    final requestId = nextRequestId();
    safeEmit(const AchievementsLoading());
    await _fetchAchievements(requestId);
  }

  Future<void> refreshAchievements() async {
    final requestId = nextRequestId();
    if (state is AchievementsLoaded) {
      final current = (state as AchievementsLoaded).achievements;
      safeEmit(AchievementsRefreshing(current));
    } else {
      safeEmit(const AchievementsLoading());
    }
    await _fetchAchievements(requestId);
  }

  Future<void> _fetchAchievements(int requestId) async {
    final result = await _repository.getAchievements();
    if (!isCurrentRequest(requestId)) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(AchievementsError(failure.errorMessage));
      },
      (achievements) {
        if (achievements.milestones.isEmpty &&
            achievements.recentRecords.isEmpty) {
          safeEmit(
            const AchievementsEmpty('No achievements yet. Keep working out!'),
          );
        } else {
          safeEmit(AchievementsLoaded(achievements));
        }
      },
    );
  }

  void reset() => safeEmit(const AchievementsInitial());
}
