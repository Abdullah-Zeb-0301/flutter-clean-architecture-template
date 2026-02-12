import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:muebly/core/models/api_response/api_response_model.dart';
import 'package:muebly/core/models/api_response/base_api_response.dart';
import 'package:muebly/core/models/auth_models/user_data_model.dart';

class AuthData extends Equatable {
  const AuthData({
    required this.message,
    required this.accessToken,
    required this.refreshToken,
    required this.user,
    this.isEmailVerified,
    this.requiresVerification,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) {
    return AuthData(
      message: json['message'] as String,
      accessToken:
          (json['tokens'] as Map<String, dynamic>)['accessToken'] as String,
      refreshToken:
          (json['tokens'] as Map<String, dynamic>)['refreshToken'] as String,
      user: UserData.fromJson(json['user'] as Map<String, dynamic>),
      isEmailVerified: json['isEmailVerified'] as bool?,
      requiresVerification: json['requiresVerification'] as bool?,
    );
  }

  static ResponseModel<BaseApiResponse<AuthData>> parseResponse(
    Response<dynamic> response,
  ) {
    return ResponseModel.fromApiResponse<BaseApiResponse<AuthData>>(
      response,
      (json) => BaseApiResponse<AuthData>.fromJson(
        json,
        AuthData.fromJson,
      ),
    );
  }

  final String message;
  final String accessToken;
  final String refreshToken;
  final UserData user;
  final bool? isEmailVerified;
  final bool? requiresVerification;

  Map<String, dynamic> toJson() => {
    'message': message,
    'accessToken': accessToken,
    'refreshToken': refreshToken,
    'user': user.toJson(),
    'isEmailVerified': isEmailVerified,
    'requiresVerification': requiresVerification,
  };

  AuthData copyWith({
    String? message,
    String? accessToken,
    String? refreshToken,
    UserData? user,
    bool? isEmailVerified,
    bool? requiresVerification,
  }) {
    return AuthData(
      message: message ?? this.message,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      user: user ?? this.user,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      requiresVerification: requiresVerification ?? this.requiresVerification,
    );
  }

  @override
  List<Object?> get props => [
    message,
    accessToken,
    refreshToken,
    user,
    isEmailVerified,
    requiresVerification,
  ];
}
