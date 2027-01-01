import '../../../features/home/domain/achievements_repository.dart';
import '../../../features/home/data/repositories/achievements_repository_impl.dart';
import '../../../features/home/presentation/cubit/achievements_cubit.dart';
import '../get_it.dart';

void setupAchievementsModule() {
  di.registerLazySingleton<AchievementsRepository>(
    () => AchievementsRepositoryImpl(di()),
  );

  di.registerFactory(() => AchievementsCubit(di()));
}
