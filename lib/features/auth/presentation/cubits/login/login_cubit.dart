import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/common_ui/widgets/app_logger.dart';
import '../../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../../core/helpers/notification_service.dart';
import '../../../../../core/networking/token_manager.dart';
import '../../../../../core/services/hive_service.dart';
import '../../../data/models/login_profile_model.dart';
import '../../../data/models/login_response_model.dart';
import '../../../data/models/params/login_params.dart';
import '../../../domain/repositories/auth_repositories/auth_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> with SafeEmitMixin<LoginState> {
  final AuthRepository _authRepository;
  final TokenManager _tokenManager = TokenManager.instance;
  final HiveService _hiveService = HiveService();
  final FirebaseTokenService _firebaseTokenService = FirebaseTokenService();

  LoginCubit(this._authRepository) : super(const LoginState()) {
    _loadSavedPreferences();
  }

  Future<void> initialize() async => _loadSavedPreferences();

  Future<void> _loadSavedPreferences() async {
    final email = await _tokenManager.getSavedEmail();
    if (isClosed) return;
    emit(state.copyWith(rememberMe: true, savedEmail: email));
  }

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  void toggleRememberMe() {
    final newValue = !state.rememberMe;
    emit(state.copyWith(rememberMe: newValue));
    if (!newValue) {
      _tokenManager.clearSavedEmail();
      emit(state.copyWith(savedEmail: null));
    }
  }

  void setRememberMe(bool value) {
    emit(state.copyWith(rememberMe: value));
    if (!value) {
      _tokenManager.clearSavedEmail();
      emit(state.copyWith(savedEmail: null));
    }
  }

  Future<void> login({required String email, required String password}) async {
    if (state.isLoading) return;
    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        loginResponse: null,
        userProfile: null,
        needsProfileCompletion: false,
      ),
    );

    final fcmToken = await _firebaseTokenService.handleToken();
    if (isClosed) return;

    final params = LoginParams(
      email: email,
      password: password,
      fcmToken: fcmToken,
    );

    if (state.rememberMe) {
      await _tokenManager.saveEmail(email);
      await _tokenManager.markSessionAsRemembered();
    } else {
      await _tokenManager.clearSavedEmail();
      await _tokenManager.markSessionAsTemporary();
    }

    final result = await _authRepository.login(params);
    if (isClosed) return;

    await result.fold(
      (failure) async {
        AppLogger.w('Login failed');
        emit(
          state.copyWith(isLoading: false, errorMessage: failure.errorMessage),
        );
      },
      (loginResponse) async {
        final userProfile = loginResponse.profile;
        if (userProfile == null) {
          final role = loginResponse.token.user.roles.contains('Trainer')
              ? 2
              : 1;
          await _tokenManager.saveUserRole(role);
          if (isClosed) return;
          emit(
            state.copyWith(
              isLoading: false,
              loginResponse: loginResponse,
              userProfile: null,
              needsProfileCompletion: true,
            ),
          );
          return;
        }

        await _hiveService.saveProfile(userProfile);
        if (userProfile.role != null) {
          await _tokenManager.saveUserRole(userProfile.role!);
        }
        if (isClosed) return;

        final needsCompletion =
            userProfile.firstName == null ||
            userProfile.lastName == null ||
            userProfile.gender == null;

        emit(
          state.copyWith(
            isLoading: false,
            loginResponse: loginResponse,
            userProfile: userProfile,
            needsProfileCompletion: needsCompletion,
          ),
        );
      },
    );
  }

  void loadLocalProfile() {
    final profile = _hiveService.getProfile();
    if (profile == null) return;
    final needsCompletion =
        profile.firstName == null ||
        profile.lastName == null ||
        profile.gender == null;
    emit(
      state.copyWith(
        userProfile: profile,
        needsProfileCompletion: needsCompletion,
        isLoading: false,
      ),
    );
  }

  Future<void> logout() async {
    await _hiveService.clearProfile();
    await _tokenManager.clearTokens();
    if (!isClosed) emit(const LoginState());
  }

  void clearError() => emit(state.copyWith(errorMessage: null));

  void reset() => emit(const LoginState());
}
