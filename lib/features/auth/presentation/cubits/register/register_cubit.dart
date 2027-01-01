import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/helpers/cubit_safety_mixin.dart';
import '../../../../../core/networking/error/failures.dart';
import '../../../data/models/params/register_params.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/repositories/auth_repositories/auth_repository.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState>
    with SafeEmitMixin<RegisterState> {
  final AuthRepository _authRepository;

  RegisterCubit(this._authRepository) : super(const RegisterState());

  void togglePasswordVisibility() =>
      safeEmit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  void setLoading(bool isLoading) =>
      safeEmit(state.copyWith(isLoading: isLoading));

  Future<void> register({
    required String userName,
    required String email,
    required String password,
    required String phoneNumber,
    required int role,
  }) async {
    if (state.isLoading) return;
    safeEmit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
        user: null,
        fieldErrors: null,
      ),
    );

    final params = RegisterParams(
      userName: userName,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
      role: role,
    );

    final result = await _authRepository.register(params);
    if (isClosed) return;

    result.fold(
      (failure) {
        if (failure is CancelledFailure) return;
        safeEmit(
          state.copyWith(
            isLoading: false,
            errorMessage: failure.errorMessage,
            user: null,
            fieldErrors: null,
          ),
        );
      },
      (user) => safeEmit(
        state.copyWith(
          isLoading: false,
          errorMessage: null,
          user: user,
          fieldErrors: null,
        ),
      ),
    );
  }

  void clearError() =>
      safeEmit(state.copyWith(errorMessage: null, fieldErrors: null));

  void clearFieldError(String fieldName) {
    final errors = state.fieldErrors;
    if (errors == null) return;
    final updatedErrors = Map<String, String>.from(errors)
      ..removeWhere((key, _) => key.toLowerCase() == fieldName.toLowerCase());
    safeEmit(
      state.copyWith(fieldErrors: updatedErrors.isEmpty ? null : updatedErrors),
    );
  }

  void clearAllFieldErrors() => safeEmit(state.copyWith(fieldErrors: null));

  void reset() => safeEmit(const RegisterState());

  void setFieldErrors(Map<String, String> errors) =>
      safeEmit(state.copyWith(fieldErrors: errors));

  void setError(String errorMessage) =>
      safeEmit(state.copyWith(errorMessage: errorMessage, isLoading: false));

  bool hasFieldError(String fieldName) =>
      state.getFieldError(fieldName) != null;

  String? getFieldError(String fieldName) => state.getFieldError(fieldName);
}
