import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/networking/token_manager.dart';
import '../../../../../core/services/hive_service.dart';
import '../../../data/models/params/complete_profile_params.dart';
import '../../../domain/repositories/profile_repository/profile_repository.dart';
import 'complete_profile_state.dart';

class CompleteProfileCubit extends Cubit<CompleteProfileState> {
  final ProfileRepository _repository;
  final HiveService _hiveService = HiveService();
  final TokenManager _tokenManager = TokenManager.instance;

  CompleteProfileCubit(this._repository) : super(const CompleteProfileState());

  Future<void> submitProfile(CompleteProfileParams params) async {
    if (state.isLoading) return;
    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    final result = await _repository.completeProfile(params);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        AppLogger.w('Profile completion failed');
        emit(
          state.copyWith(isLoading: false, errorMessage: failure.errorMessage),
        );
      },
      (profileModel) async {
        await _hiveService.saveProfile(profileModel);
        if (profileModel.role != null) {
          await _tokenManager.saveUserRole(profileModel.role!);
        }
        if (isClosed) return;
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: null,
            isSuccess: true,
            userProfile: profileModel,
          ),
        );
      },
    );
  }

  void clearError() => emit(state.copyWith(errorMessage: null));
  void reset() => emit(const CompleteProfileState());
}
