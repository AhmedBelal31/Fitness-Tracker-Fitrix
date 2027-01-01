import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/networking/token_manager.dart';
import '../../../../../core/services/hive_service.dart';
import '../../../data/models/login_profile_model.dart';
import '../../../domain/repositories/auth_repositories/auth_repository.dart';

part 'auth_check_state.dart';

class AuthCheckCubit extends Cubit<AuthCheckState> {
  final AuthRepository _authRepository;
  final TokenManager _tokenManager;
  final HiveService _hiveService;

  AuthCheckCubit({
    required AuthRepository authRepository,
    TokenManager? tokenManager,
    HiveService? hiveService,
  }) : _authRepository = authRepository,
       _tokenManager = tokenManager ?? TokenManager.instance,
       _hiveService = hiveService ?? HiveService(),
       super(AuthCheckInitial());

  Future<void> checkAuthStatus() async {
    if (isClosed) return;
    emit(AuthCheckLoading());

    try {
      final isSessionRemembered = await _tokenManager.isSessionRemembered();
      if (!isSessionRemembered) {
        await _clearSessionAndEmitUnauthenticated();
        return;
      }

      final token = await _tokenManager.getAccessToken();
      if (token == null || token.isEmpty) {
        if (!isClosed) emit(AuthCheckUnauthenticated());
        return;
      }

      final isExpired = await _tokenManager.isTokenExpired();
      if (isExpired) {
        final refreshResult = await _authRepository.refreshSession();
        if (isClosed) return;
        final refreshed = refreshResult.isRight();
        if (!refreshed) {
          AppLogger.w('Session refresh failed during auth check');
          await _clearSessionAndEmitUnauthenticated();
          return;
        }
      }

      if (isClosed) return;
      final userProfile = _hiveService.getProfile();
      if (userProfile == null) {
        await _tokenManager.clearTokens();
        if (!isClosed) emit(AuthCheckUnauthenticated());
        return;
      }

      emit(AuthCheckAuthenticated(userProfile));
    } catch (e, stack) {
      AppLogger.e('Error during auth check', error: e, stackTrace: stack);
      await _clearSessionAndEmitUnauthenticated();
    }
  }

  Future<void> _clearSessionAndEmitUnauthenticated() async {
    await _tokenManager.clearTokens();
    await _hiveService.clearProfile();
    if (!isClosed) emit(AuthCheckUnauthenticated());
  }
}
