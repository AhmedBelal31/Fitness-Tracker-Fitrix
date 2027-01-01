import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:fitrix/core/networking/error/failures.dart';
import 'package:fitrix/core/networking/token_manager.dart';
import 'package:fitrix/core/services/hive_service.dart';
import 'package:fitrix/features/auth/data/models/login_profile_model.dart';
import 'package:fitrix/features/auth/domain/repositories/auth_repositories/auth_repository.dart';
import 'package:fitrix/features/auth/presentation/cubits/auth_check/auth_check_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAuthRepository implements AuthRepository {
  Either<Failure, void> refreshResult = const Right(null);
  int refreshCalls = 0;
  Completer<Either<Failure, void>>? refreshCompleter;

  @override
  Future<Either<Failure, void>> refreshSession() async {
    refreshCalls++;
    if (refreshCompleter != null) return refreshCompleter!.future;
    return refreshResult;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeTokenManager implements TokenManager {
  bool remembered;
  String? accessToken;
  bool expired;
  bool tokensCleared = false;

  _FakeTokenManager({
    this.remembered = true,
    this.accessToken = 'valid-token',
    this.expired = false,
  });

  @override
  Future<bool> isSessionRemembered() async => remembered;

  @override
  Future<String?> getAccessToken() async => accessToken;

  @override
  Future<bool> isTokenExpired() async => expired;

  @override
  Future<void> clearTokens() async {
    tokensCleared = true;
    accessToken = null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHiveService implements HiveService {
  LoginProfileModel? profile;
  bool cleared = false;

  _FakeHiveService({this.profile});

  @override
  LoginProfileModel? getProfile() => profile;

  @override
  Future<void> clearProfile() async {
    cleared = true;
    profile = null;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

LoginProfileModel _sampleProfile() =>
    LoginProfileModel(firstName: 'Ahmed', lastName: 'Belal', role: 1);

void main() {
  group('AuthCheckCubit', () {
    test(
      'clears session and emits unauthenticated when not remembered',
      () async {
        final tokenManager = _FakeTokenManager(remembered: false);
        final hiveService = _FakeHiveService(profile: _sampleProfile());
        final cubit = AuthCheckCubit(
          authRepository: _FakeAuthRepository(),
          tokenManager: tokenManager,
          hiveService: hiveService,
        );

        await cubit.checkAuthStatus();
        final finalState = cubit.state;
        await cubit.close();

        expect(tokenManager.tokensCleared, isTrue);
        expect(hiveService.cleared, isTrue);
        expect(finalState, isA<AuthCheckUnauthenticated>());
      },
    );

    test('emits unauthenticated when token is missing', () async {
      final cubit = AuthCheckCubit(
        authRepository: _FakeAuthRepository(),
        tokenManager: _FakeTokenManager(accessToken: null),
        hiveService: _FakeHiveService(profile: _sampleProfile()),
      );

      await cubit.checkAuthStatus();
      final finalState = cubit.state;
      await cubit.close();

      expect(finalState, isA<AuthCheckUnauthenticated>());
    });

    test(
      'emits authenticated when token is valid and profile exists',
      () async {
        final profile = _sampleProfile();
        final cubit = AuthCheckCubit(
          authRepository: _FakeAuthRepository(),
          tokenManager: _FakeTokenManager(expired: false),
          hiveService: _FakeHiveService(profile: profile),
        );

        await cubit.checkAuthStatus();
        final finalState = cubit.state;
        await cubit.close();

        expect(finalState, isA<AuthCheckAuthenticated>());
        expect((finalState as AuthCheckAuthenticated).user, profile);
      },
    );

    test(
      'refreshes expired token via AuthRepository and authenticates',
      () async {
        final repo = _FakeAuthRepository();
        final cubit = AuthCheckCubit(
          authRepository: repo,
          tokenManager: _FakeTokenManager(expired: true),
          hiveService: _FakeHiveService(profile: _sampleProfile()),
        );

        await cubit.checkAuthStatus();
        final finalState = cubit.state;
        await cubit.close();

        expect(repo.refreshCalls, 1);
        expect(finalState, isA<AuthCheckAuthenticated>());
      },
    );

    test('clears session when expired token refresh fails', () async {
      final repo = _FakeAuthRepository()
        ..refreshResult = Left(ServerFailure('expired'));
      final tokenManager = _FakeTokenManager(expired: true);
      final hiveService = _FakeHiveService(profile: _sampleProfile());
      final cubit = AuthCheckCubit(
        authRepository: repo,
        tokenManager: tokenManager,
        hiveService: hiveService,
      );

      await cubit.checkAuthStatus();
      final finalState = cubit.state;
      await cubit.close();

      expect(tokenManager.tokensCleared, isTrue);
      expect(hiveService.cleared, isTrue);
      expect(finalState, isA<AuthCheckUnauthenticated>());
    });

    test('does not emit after cubit is closed during refresh', () async {
      final completer = Completer<Either<Failure, void>>();
      final repo = _FakeAuthRepository()..refreshCompleter = completer;
      final cubit = AuthCheckCubit(
        authRepository: repo,
        tokenManager: _FakeTokenManager(expired: true),
        hiveService: _FakeHiveService(profile: _sampleProfile()),
      );

      final future = cubit.checkAuthStatus();
      await Future<void>.delayed(Duration.zero);
      await cubit.close();
      completer.complete(const Right(null));
      await future;
    });
  });
}
