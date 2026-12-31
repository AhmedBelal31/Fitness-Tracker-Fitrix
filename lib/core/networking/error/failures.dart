import 'package:dio/dio.dart';
import '../../../generated/l10n.dart';
import '../../common_ui/widgets/app_logger.dart';
import 'error_response_model.dart';

abstract class Failure {
  final String errorMessage;
  const Failure(this.errorMessage);
}

class CancelledFailure extends ServerFailure {
  CancelledFailure([super.errorMessage = 'Request cancelled.']);
}

class ServerFailure extends Failure {
  ServerFailure(super.errorMessage);

  factory ServerFailure.fromDioException(DioException dioException) {
    AppLogger.w('DioException type: ${dioException.type.name}');

    if (dioException.response != null) {
      return ServerFailure.fromResponse(
        dioException.response?.statusCode,
        dioException.response?.data,
      );
    }

    return switch (dioException.type) {
      DioExceptionType.connectionTimeout => ServerFailure(
        'Connection timeout with the API server. Please try again later.',
      ),
      DioExceptionType.sendTimeout => ServerFailure(
        'Send timeout with the API server. Please try again later.',
      ),
      DioExceptionType.receiveTimeout => ServerFailure(
        'Receive timeout with the API server. Please try again later.',
      ),
      DioExceptionType.cancel => CancelledFailure(),
      DioExceptionType.connectionError => ServerFailure(
        'Connection error occurred. Please check your internet connection and try again.',
      ),
      _ => ServerFailure('An unknown error occurred. Please try again later.'),
    };
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    try {
      if (response is Map<String, dynamic>) {
        final errorResponse = ErrorResponseModel.fromJson(response);
        return ServerFailure(errorResponse.details);
      }
    } catch (e) {
      AppLogger.w('Failed to parse ErrorResponseModel', error: e);
    }

    if (response is String && _looksLikeHtml(response)) {
      return ServerFailure(S.current.error_unexpected);
    }

    final locale = S.current;
    return ServerFailure(switch (statusCode) {
      400 => locale.error_400,
      401 => locale.error_401,
      403 => locale.error_401_403,
      404 => locale.error_404,
      405 => locale.error_405,
      406 => locale.error_406,
      408 => locale.error_408,
      409 => locale.error_409,
      410 => locale.error_410,
      411 => locale.error_411,
      412 => locale.error_412,
      413 => locale.error_413,
      414 => locale.error_414,
      415 => locale.error_415,
      422 => locale.error_422,
      429 => locale.error_429,
      500 => locale.error_500,
      501 => locale.error_501,
      502 => locale.error_502,
      503 => locale.error_503,
      504 => locale.error_504,
      505 => locale.error_505,
      _ => locale.error_unexpected,
    });
  }

  static bool _looksLikeHtml(String value) {
    final lower = value.toLowerCase();
    return lower.contains('<!doctype') || lower.contains('<html');
  }
}

class ProfileNotFoundFailure extends Failure {
  const ProfileNotFoundFailure(super.errorMessage);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure(super.message);
}
