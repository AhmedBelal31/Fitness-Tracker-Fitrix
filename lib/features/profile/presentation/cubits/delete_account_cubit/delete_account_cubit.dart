import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitrix/core/common_ui/widgets/app_logger.dart';
import 'package:fitrix/core/helpers/cubit_safety_mixin.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import 'package:fitrix/core/services/hive_service.dart';
import 'package:fitrix/core/services/signalr_service.dart';
import 'package:fitrix/features/auth/domain/repositories/profile_repository/profile_repository.dart';
import 'delete_account_state.dart';

class DeleteAccountCubit extends Cubit<DeleteAccountState>
    with SafeEmitMixin<DeleteAccountState> {
  final ProfileRepository _profileRepository;
  final TokenManager _tokenManager;
  final HiveService _hiveService;
  final SignalRService _signalRService;

  DeleteAccountCubit(
    this._profileRepository, {
    TokenManager? tokenManager,
    HiveService? hiveService,
    SignalRService? signalRService,
  }) : _tokenManager = tokenManager ?? TokenManager.instance,
       _hiveService = hiveService ?? HiveService(),
       _signalRService = signalRService ?? SignalRService.instance,
       super(DeleteAccountInitial());

  Future<void> deleteAccount() async {
    if (state is DeleteAccountLoading) return;
    emit(DeleteAccountLoading());

    final result = await _profileRepository.deleteAccount();
    if (isClosed) return;

    await result.fold(
      (failure) async {
        AppLogger.w('Delete account failed');
        emit(DeleteAccountError(failure.errorMessage));
      },
      (_) async {
        try {
          await _signalRService.disconnect();
          await _hiveService.clearAll();
          await _tokenManager.clearAll();
        } catch (e, stack) {
          AppLogger.w(
            'Error during post-deletion cleanup',
            error: e,
            stackTrace: stack,
          );
        }
        if (!isClosed) emit(DeleteAccountSuccess());
      },
    );
  }
}
