

import 'package:equatable/equatable.dart';

enum DriverStatus { offline, online, onRide }

class DriverModel extends Equatable {
  final String id;
  final bool isVerified;
  final DriverStatus status;
  final double ratingAvg;
  final double lastLat;
  final double lastLng;
  final int totalRides;
  final DateTime updatedAt;
  final String? idDocumentType;
  final String? idDocumentUrl;
  final bool idVerified;
  final String? idRejectionReason;

  const DriverModel({
    required this.id,
    required this.isVerified,
    required this.status,
    required this.ratingAvg,
    required this.lastLat,
    required this.lastLng,
    required this.totalRides,
    required this.updatedAt,
    this.idDocumentType,
    this.idDocumentUrl,
    required this.idVerified,
    this.idRejectionReason,
  });

  // ==========================
  // FROM JSON
  // ==========================
  factory DriverModel.fromJson(Map<String, dynamic> json) {
    return DriverModel(
      id: json['id'] ?? '',
      isVerified: json['is_verified'] ?? false,
      status: _statusFromString(json['current_status']),
      ratingAvg: _toDouble(json['rating_avg']),
      lastLat: _toDouble(json['last_lat']),
      lastLng: _toDouble(json['last_lng']),
      totalRides: json['total_rides'] ?? 0,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : DateTime.now(),
      idDocumentType: json['id_document_type'],
      idDocumentUrl: json['id_document_url'],
      idVerified: json['id_verified'] ?? false,
      idRejectionReason: json['id_rejection_reason'],
    );
  }

  // ==========================
  // TO JSON
  // ==========================
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'is_verified': isVerified,
      'current_status': status.name,
      'rating_avg': ratingAvg,
      'last_lat': lastLat,
      'last_lng': lastLng,
      'total_rides': totalRides,
      'updated_at': updatedAt.toIso8601String(),
      'id_document_type': idDocumentType,
      'id_document_url': idDocumentUrl,
      'id_verified': idVerified,
      'id_rejection_reason': idRejectionReason,
    };
  }

  // ==========================
  // COPY WITH
  // ==========================
  DriverModel copyWith({
    bool? isVerified,
    DriverStatus? status,
    double? ratingAvg,
    double? lastLat,
    double? lastLng,
    int? totalRides,
    DateTime? updatedAt,
    String? idDocumentType,
    String? idDocumentUrl,
    bool? idVerified,
    String? idRejectionReason,
  }) {
    return DriverModel(
      id: id,
      isVerified: isVerified ?? this.isVerified,
      status: status ?? this.status,
      ratingAvg: ratingAvg ?? this.ratingAvg,
      lastLat: lastLat ?? this.lastLat,
      lastLng: lastLng ?? this.lastLng,
      totalRides: totalRides ?? this.totalRides,
      updatedAt: updatedAt ?? this.updatedAt,
      idDocumentType: idDocumentType ?? this.idDocumentType,
      idDocumentUrl: idDocumentUrl ?? this.idDocumentUrl,
      idVerified: idVerified ?? this.idVerified,
      idRejectionReason: idRejectionReason ?? this.idRejectionReason,
    );
  }

  // ==========================
  // HELPERS
  // ==========================
  bool get isOnline => status == DriverStatus.online;
  bool get isOnRide => status == DriverStatus.onRide;
  bool get isAvailable =>
      status == DriverStatus.online && isVerified && idVerified;

  // ==========================
  // PRIVATE HELPERS
  // ==========================
  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static DriverStatus _statusFromString(String? value) {
    switch (value) {
      case 'online':
        return DriverStatus.online;
      case 'on_ride':
        return DriverStatus.onRide;
      default:
        return DriverStatus.offline;
    }
  }

  @override
  List<Object?> get props => [
    id,
    isVerified,
    status,
    ratingAvg,
    lastLat,
    lastLng,
    totalRides,
    updatedAt,
    idDocumentType,
    idDocumentUrl,
    idVerified,
    idRejectionReason,
  ];
}
