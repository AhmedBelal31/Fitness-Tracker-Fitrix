part of 'register_cubit.dart';

class RegisterState extends Equatable {
  final bool isLoading;
  final bool isPasswordVisible;
  final String? errorMessage;
  final UserModel? user;
  final Map<String, String>? fieldErrors;

  const RegisterState({
    this.isLoading = false,
    this.isPasswordVisible = false,
    this.errorMessage,
    this.user,
    this.fieldErrors,
  });

  bool get hasError => errorMessage != null;
  bool get hasFieldErrors => fieldErrors != null && fieldErrors!.isNotEmpty;
  bool get isSuccess => user != null && !isLoading;

  String? getFieldError(String fieldName) {
    if (fieldErrors == null || fieldErrors!.isEmpty) return null;

    if (fieldErrors!.containsKey(fieldName)) {
      return fieldErrors![fieldName];
    }

    final key = fieldErrors!.keys.firstWhere(
      (key) => key.toLowerCase() == fieldName.toLowerCase(),
      orElse: () => '',
    );

    return key.isNotEmpty ? fieldErrors![key] : null;
  }

  bool hasErrorForField(String fieldName) {
    return getFieldError(fieldName) != null;
  }

  List<String> get errorFields {
    return fieldErrors?.keys.toList() ?? [];
  }

  int get fieldErrorCount {
    return fieldErrors?.length ?? 0;
  }

  RegisterState copyWith({
    bool? isLoading,
    bool? isPasswordVisible,
    String? errorMessage,
    UserModel? user,
    Map<String, String>? fieldErrors,
  }) {
    return RegisterState(
      isLoading: isLoading ?? this.isLoading,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      errorMessage: errorMessage,
      user: user,
      fieldErrors: fieldErrors,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    isPasswordVisible,
    errorMessage,
    user,
    fieldErrors,
  ];

  @override
  String toString() {
    return 'RegisterState(isLoading: $isLoading, isPasswordVisible: $isPasswordVisible, hasError: $hasError, hasFieldErrors: $hasFieldErrors, isSuccess: $isSuccess)';
  }
}
