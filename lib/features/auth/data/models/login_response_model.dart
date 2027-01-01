import 'package:equatable/equatable.dart';
import 'login_profile_model.dart';

class LoginResponseModel extends Equatable {
  final TokenModel token;
  final LoginProfileModel? profile;

  const LoginResponseModel({required this.token, this.profile});

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      token: TokenModel.fromJson(json['token']),
      profile: json['profile'] != null
          ? LoginProfileModel.fromJson(json['profile'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'token': token.toJson(),
    if (profile != null) 'profile': profile!.toJson(),
  };

  @override
  List<Object?> get props => [token, profile];
}

class TokenModel extends Equatable {
  final String accessToken;
  final String refreshToken;
  final DateTime expiresOnUtc;
  final UserLoginModel user;

  const TokenModel({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresOnUtc,
    required this.user,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    final expiryString = json['expiresOnUtc'] as String;
    final expiryDate = expiryString.endsWith('Z')
        ? DateTime.parse(expiryString)
        : DateTime.parse('${expiryString}Z');

    return TokenModel(
      accessToken: json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      expiresOnUtc: expiryDate,
      user: UserLoginModel.fromJson(json['user']),
    );
  }

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'expiresOnUtc': expiresOnUtc.toIso8601String(),
    'user': user.toJson(),
  };

  @override
  List<Object?> get props => [accessToken, refreshToken, expiresOnUtc, user];
}

class UserLoginModel extends Equatable {
  final String userId;
  final String email;
  final List<String> roles;

  const UserLoginModel({
    required this.userId,
    required this.email,
    required this.roles,
  });

  factory UserLoginModel.fromJson(Map<String, dynamic> json) {
    return UserLoginModel(
      userId: json['userId'] ?? '',
      email: json['email'] ?? '',
      roles: List<String>.from(json['roles'] ?? []),
    );
  }

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'email': email,
    'roles': roles,
  };

  @override
  List<Object?> get props => [userId, email, roles];
}
