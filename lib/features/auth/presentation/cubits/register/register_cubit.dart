import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../data/models/params/register_params.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/repositories/auth_repositories/auth_repository.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final AuthRepository _authRepository;

  RegisterCubit(this._authRepository) : super(const RegisterState());

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  void setLoading(bool isLoading) {
    emit(state.copyWith(isLoading: isLoading));
  }

  Future<void> register({
    required String userName,
    required String email,
    required String password,
    required String phoneNumber,
    required int role,
  }) async {
    emit(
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

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: failure.errorMessage,
            user: null,
            fieldErrors: _extractFieldErrors(failure.errorMessage),
          ),
        );
      },
      (user) {
        emit(
          state.copyWith(
            isLoading: false,
            errorMessage: null,
            user: user,
            fieldErrors: null,
          ),
        );
      },
    );
  }

  Map<String, String>? _extractFieldErrors(String errorMessage) {
    return null;
  }

  void clearError() {
    emit(state.copyWith(errorMessage: null, fieldErrors: null));
  }

  void clearFieldError(String fieldName) {
    if (state.fieldErrors != null) {
      final updatedErrors = Map<String, String>.from(state.fieldErrors!);

      updatedErrors.removeWhere(
        (key, value) => key.toLowerCase() == fieldName.toLowerCase(),
      );

      emit(
        state.copyWith(
          fieldErrors: updatedErrors.isEmpty ? null : updatedErrors,
        ),
      );
    }
  }

  void clearAllFieldErrors() {
    emit(state.copyWith(fieldErrors: null));
  }

  void reset() {
    emit(const RegisterState());
  }

  void setFieldErrors(Map<String, String> errors) {
    emit(state.copyWith(fieldErrors: errors));
  }

  void setError(String errorMessage) {
    emit(state.copyWith(errorMessage: errorMessage, isLoading: false));
  }

  bool hasFieldError(String fieldName) {
    return state.getFieldError(fieldName) != null;
  }

  String? getFieldError(String fieldName) {
    return state.getFieldError(fieldName);
  }
}
