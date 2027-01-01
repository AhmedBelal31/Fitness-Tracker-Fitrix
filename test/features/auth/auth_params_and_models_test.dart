import 'package:fitrix/features/auth/data/models/params/login_params.dart';
import 'package:fitrix/features/auth/data/models/params/register_params.dart';
import 'package:fitrix/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Auth Params & UserModel', () {
    test('LoginParams omits fcmToken when null and includes it when set', () {
      const withoutToken = LoginParams(email: 'a@b.com', password: 'secret');
      expect(withoutToken.toJson(), {'email': 'a@b.com', 'password': 'secret'});

      const withToken = LoginParams(
        email: 'a@b.com',
        password: 'secret',
        fcmToken: 'fcm-1',
      );
      expect(withToken.toJson()['fcmToken'], 'fcm-1');
    });

    test('RegisterParams serializes and supports copyWith', () {
      const params = RegisterParams(
        userName: 'ahmed',
        email: 'a@b.com',
        password: 'pw',
        phoneNumber: '0100',
        role: 1,
      );
      expect(params.toJson()['role'], 1);
      expect(params.copyWith(role: 2).role, 2);
    });

    test('UserModel parses int and string roles safely with fallbacks', () {
      final intRole = UserModel.fromJson({
        'id': 'u1',
        'username': 'ahmed',
        'email': 'a@b.com',
        'phone': '0100',
        'role': 2,
      });
      expect(intRole.userName, 'ahmed');
      expect(intRole.phoneNumber, '0100');
      expect(intRole.role, '2');

      final fallback = UserModel.fromJson({});
      expect(fallback.userName, '');
      expect(fallback.role, 'user');
    });
  });
}
