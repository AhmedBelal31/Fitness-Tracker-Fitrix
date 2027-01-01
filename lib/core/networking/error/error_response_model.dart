class ErrorResponseModel {
  final String? type;
  final String title;
  final int? status;
  final Map<String, List<String>>? errors;
  final String? traceId;
  final String? detail;

  ErrorResponseModel({
    this.type,
    required this.title,
    this.status,
    this.errors,
    this.traceId,
    this.detail,
  });

  factory ErrorResponseModel.fromJson(Map<String, dynamic> json) {
    return ErrorResponseModel(
      type: json['type'] as String?,
      title:
          json['title'] as String? ??
          json['message'] as String? ??
          json['error'] as String? ??
          'An error occurred',
      status: json['status'] as int? ?? json['statusCode'] as int?,
      errors: _parseErrors(json['errors']),
      traceId: json['traceId'] as String?,
      detail: json['detail'] as String? ?? json['details'] as String?,
    );
  }

  static Map<String, List<String>>? _parseErrors(dynamic errorsData) {
    if (errorsData == null) return null;

    if (errorsData is Map<String, dynamic>) {
      final Map<String, List<String>> parsedErrors = {};

      errorsData.forEach((key, value) {
        if (value is List) {
          parsedErrors[key] = value.map((e) => e.toString()).toList();
        } else if (value is String) {
          parsedErrors[key] = [value];
        } else {
          parsedErrors[key] = [value.toString()];
        }
      });

      return parsedErrors;
    }

    return null;
  }

  String get message {
    if (errors != null && errors!.isNotEmpty) {
      final firstError = errors!.values.first;
      if (firstError.isNotEmpty) {
        return firstError.first;
      }
    }
    return detail ?? title;
  }

  String get details {
    if (errors != null && errors!.isNotEmpty) {
      final List<String> allErrors = [];
      errors!.forEach((field, messages) {
        allErrors.addAll(messages);
      });
      return allErrors.join(', ');
    }
    return detail ?? title;
  }

  String? getFieldError(String fieldName) {
    if (errors == null) return null;

    if (errors!.containsKey(fieldName)) {
      final fieldErrors = errors![fieldName];
      return fieldErrors != null && fieldErrors.isNotEmpty
          ? fieldErrors.first
          : null;
    }

    final key = errors!.keys.firstWhere(
      (key) => key.toLowerCase() == fieldName.toLowerCase(),
      orElse: () => '',
    );

    if (key.isNotEmpty) {
      final fieldErrors = errors![key];
      return fieldErrors != null && fieldErrors.isNotEmpty
          ? fieldErrors.first
          : null;
    }

    return null;
  }

  List<String>? getFieldErrors(String fieldName) {
    if (errors == null) return null;

    if (errors!.containsKey(fieldName)) {
      return errors![fieldName];
    }

    final key = errors!.keys.firstWhere(
      (key) => key.toLowerCase() == fieldName.toLowerCase(),
      orElse: () => '',
    );

    if (key.isNotEmpty) {
      return errors![key];
    }

    return null;
  }

  bool get hasValidationErrors => errors != null && errors!.isNotEmpty;

  String get formattedMessage {
    if (hasValidationErrors) {
      final List<String> formattedErrors = [];
      errors!.forEach((field, messages) {
        for (var message in messages) {
          formattedErrors.add('• $message');
        }
      });
      return formattedErrors.join('\n');
    }
    return detail ?? title;
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'title': title,
      'status': status,
      'errors': errors,
      'traceId': traceId,
      'detail': detail,
    };
  }

  @override
  String toString() {
    return 'ErrorResponseModel(type: $type, title: $title, status: $status, errors: $errors, traceId: $traceId, detail: $detail)';
  }
}
