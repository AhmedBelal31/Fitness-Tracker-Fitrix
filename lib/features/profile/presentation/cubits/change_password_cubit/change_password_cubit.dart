import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../../core/networking/error/failures.dart';
import '../../../../auth/data/models/params/reset_password_request_params.dart';
import '../../../../auth/domain/repositories/profile_repository/profile_repository.dart';
import 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState>
    with SafeEmitMixin<ChangePasswordState> {
  final ProfileRepository _profileRepository;

  ChangePasswordCubit(this._profileRepository) : super(ChangePasswordInitial());

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    if (state is ChangePasswordLoading) return;
    safeEmit(ChangePasswordLoading());

    final request = ChangePasswordRequest(
      currentPassword: currentPassword,
      newPassword: newPassword,
      confirmPassword: confirmPassword,
    );

    final result = await _profileRepository.changePassword(request);
    if (isClosed) return;

    result.fold((failure) {
      if (failure is CancelledFailure) return;
      safeEmit(ChangePasswordError(failure.errorMessage));
    }, (_) => safeEmit(ChangePasswordSuccess()));
  }
}
