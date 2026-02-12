import 'package:equatable/equatable.dart';

class UserData extends Equatable {
  const UserData({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.isEmailVerified,
    required this.profileStatus,
    this.credits = 0,
    this.createdAt,
    this.lastLogin,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String? ?? '',
      isEmailVerified: json['isEmailVerified'] as bool,
      profileStatus: json['profileStatus'] as String,
      credits: (json['credits'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] as String?,
      lastLogin: json['lastLogin'] as String?,
    );
  }

  final String id;
  final String name;
  final String email;
  final String phone;
  final bool isEmailVerified;
  final String profileStatus;
  final int credits;
  final String? createdAt;
  final String? lastLogin;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'isEmailVerified': isEmailVerified,
    'profileStatus': profileStatus,
    'credits': credits,
    'createdAt': createdAt,
    'lastLogin': lastLogin,
  };

  UserData copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    bool? isEmailVerified,
    String? profileStatus,
    int? credits,
    String? createdAt,
    String? lastLogin,
  }) {
    return UserData(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      profileStatus: profileStatus ?? this.profileStatus,
      credits: credits ?? this.credits,
      createdAt: createdAt ?? this.createdAt,
      lastLogin: lastLogin ?? this.lastLogin,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    email,
    phone,
    isEmailVerified,
    profileStatus,
    credits,
    createdAt,
    lastLogin,
  ];
}
