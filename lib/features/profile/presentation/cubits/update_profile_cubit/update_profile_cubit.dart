import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/helpers/cubit_safety_mixin.dart';
import 'package:fitrix/core/services/hive_service.dart';
import '../../../../auth/data/models/params/update_profile_params.dart';
import '../../../../auth/domain/repositories/profile_repository/profile_repository.dart';
import 'update_profile_state.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState>
    with SafeEmitMixin<UpdateProfileState> {
  final ProfileRepository _profileRepository;
  final HiveService _hiveService;

  UpdateProfileCubit(this._profileRepository, {HiveService? hiveService})
    : _hiveService = hiveService ?? HiveService(),
      super(const UpdateProfileState()) {
    loadCurrentProfile();
  }

  Future<void> loadCurrentProfile() async {
    emit(state.copyWith(isLoading: true));
    final result = await _profileRepository.getProfile();
    if (isClosed) return;

    result.fold(
      (failure) {
        AppLogger.w('Failed to load profile');
        emit(
          state.copyWith(isLoading: false, errorMessage: failure.errorMessage),
        );
      },
      (profile) =>
          emit(state.copyWith(isLoading: false, currentProfile: profile)),
    );
  }

  Future<void> updateProfile(UpdateProfileParams params) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final result = await _profileRepository.updateProfile(params);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        AppLogger.w('Profile update failed');
        emit(
          state.copyWith(isLoading: false, errorMessage: failure.errorMessage),
        );
      },
      (updatedProfile) async {
        await _hiveService.saveProfile(updatedProfile);
        if (isClosed) return;
        emit(
          state.copyWith(
            isLoading: false,
            isSuccess: true,
            currentProfile: updatedProfile,
          ),
        );
      },
    );
  }

  void clearError() => emit(state.copyWith(errorMessage: null));
  void clearSuccess() => emit(state.copyWith(isSuccess: false));
}
