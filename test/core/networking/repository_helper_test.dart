import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:fitrix/core/helpers/repository_helper.dart';
import 'package:fitrix/core/networking/error/failures.dart';
import 'package:fitrix/generated/l10n.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestRepository extends RepositoryHelper {}

void main() {
  setUpAll(() async {
    await S.load(const Locale('en'));
  });

  group('RepositoryHelper', () {
    final repo = _TestRepository();

    test('returns Right when apiCall succeeds', () async {
      final result = await repo.execute(() async => 'ok');

      expect(result.isRight(), isTrue);
      result.fold((_) => fail('Expected Right'), (r) => expect(r, 'ok'));
    });

    test('maps DioExceptionType.cancel to CancelledFailure', () async {
      final result = await repo.execute<String>(() async {
        throw DioException(
          requestOptions: RequestOptions(path: '/test'),
          type: DioExceptionType.cancel,
        );
      });

      result.fold(
        (failure) => expect(failure, isA<CancelledFailure>()),
        (_) => fail('Expected Left(CancelledFailure)'),
      );
    });

    test('maps validation error response to ServerFailureWithFields', () async {
      final result = await repo.execute<String>(() async {
        throw DioException(
          requestOptions: RequestOptions(path: '/auth/register'),
          response: Response(
            requestOptions: RequestOptions(path: '/auth/register'),
            statusCode: 400,
            data: {
              'message': 'Validation failed',
              'errors': {
                'email': ['Email is already taken'],
              },
            },
          ),
        );
      });

      result.fold((failure) {
        expect(failure, isA<ServerFailureWithFields>());
        final fieldsFailure = failure as ServerFailureWithFields;
        expect(fieldsFailure.fieldErrors?['email'], 'Email is already taken');
      }, (_) => fail('Expected Left(ServerFailureWithFields)'));
    });

    test('sanitizes raw HTML error responses', () async {
      final result = await repo.execute<String>(() async {
        throw DioException(
          requestOptions: RequestOptions(path: '/broken'),
          response: Response(
            requestOptions: RequestOptions(path: '/broken'),
            statusCode: 502,
            data: '<!DOCTYPE html><html><body>502 Bad Gateway</body></html>',
          ),
        );
      });

      result.fold((failure) {
        expect(failure, isA<ServerFailure>());
        expect(failure.errorMessage.toLowerCase(), isNot(contains('<html')));
      }, (_) => fail('Expected Left(ServerFailure)'));
    });

    test('maps unexpected exception to ServerFailure', () async {
      final result = await repo.execute<String>(() async {
        throw StateError('boom');
      });

      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Expected Left(ServerFailure)'),
      );
    });
  });
}
