import 'package:equatable/equatable.dart';

enum UserRole { passenger, driver, admin }

class ProfileModel extends Equatable {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final UserRole role;
  final String? avatarUrl;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const ProfileModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.avatarUrl,
    required this.createdAt,
    this.updatedAt,
  });

  // ==========================
  // FROM JSON
  // ==========================
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] ?? '',
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      role: _roleFromString(json['role']),
      avatarUrl: json['avatar_url'],
      createdAt: _parseDate(json['created_at']) ?? DateTime.now(),
      updatedAt: _parseDate(json['updated_at']),
    );
  }

  // ==========================
  // TO JSON
  // ==========================
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'role': role.name,
      'avatar_url': avatarUrl,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // ==========================
  // COPY WITH
  // ==========================
  ProfileModel copyWith({
    String? fullName,
    String? email,
    String? phone,
    UserRole? role,
    String? avatarUrl,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // ==========================
  // HELPERS BUSINESS
  // ==========================

  bool get isPassenger => role == UserRole.passenger;
  bool get isDriver => role == UserRole.driver;
  bool get isAdmin => role == UserRole.admin;

  bool get hasAvatar =>
      avatarUrl != null && avatarUrl!.isNotEmpty;

  bool get isComplete =>
      fullName.trim().isNotEmpty &&
          email.trim().isNotEmpty &&
          phone.trim().isNotEmpty;

  String get firstName =>
      fullName.trim().isEmpty
          ? ''
          : fullName.trim().split(' ').first;

  String get initials {
    if (fullName.trim().isEmpty) return '?';

    final parts =
    fullName.trim().split(' ').where((e) => e.isNotEmpty).toList();

    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get maskedPhone {
    if (phone.length < 6) return phone;
    return '${phone.substring(0, 3)}****${phone.substring(phone.length - 2)}';
  }

  String get maskedEmail {
    if (!email.contains('@')) return email;

    final parts = email.split('@');
    if (parts.first.length < 2) return email;

    return '${parts.first.substring(0, 2)}***@${parts.last}';
  }

  // ==========================
  // PRIVATE HELPERS
  // ==========================

  static UserRole _roleFromString(String? value) {
    return UserRole.values.firstWhere(
          (e) => e.name == value,
      orElse: () => UserRole.passenger,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }

  @override
  List<Object?> get props => [
    id,
    fullName,
    email,
    phone,
    role,
    avatarUrl,
    createdAt,
    updatedAt,
  ];
}
