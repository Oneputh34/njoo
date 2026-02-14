import 'package:equatable/equatable.dart';

enum VehicleType { taxi, moto, car, van }

class VehicleModel extends Equatable {
  final String id;
  final String driverId;
  final VehicleType type;
  final String plateNumber;
  final String? model;
  final String? color;
  final DateTime createdAt;
  final String? insuranceUrl;
  final bool isVerified;

  const VehicleModel({
    required this.id,
    required this.driverId,
    required this.type,
    required this.plateNumber,
    this.model,
    this.color,
    required this.createdAt,
    this.insuranceUrl,
    required this.isVerified,
  });

  // ==========================
  // FROM JSON
  // ==========================
  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      id: json['id'] ?? '',
      driverId: json['driver_id'] ?? '',
      type: _typeFromString(json['type']),
      plateNumber: json['plate_number'] ?? '',
      model: json['model'],
      color: json['color'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      insuranceUrl: json['insurance_url'],
      isVerified: json['is_verified'] ?? false,
    );
  }

  // ==========================
  // TO JSON
  // ==========================
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'driver_id': driverId,
      'type': type.name,
      'plate_number': plateNumber,
      'model': model,
      'color': color,
      'created_at': createdAt.toIso8601String(),
      'insurance_url': insuranceUrl,
      'is_verified': isVerified,
    };
  }

  // ==========================
  // COPY WITH
  // ==========================
  VehicleModel copyWith({
    VehicleType? type,
    String? plateNumber,
    String? model,
    String? color,
    String? insuranceUrl,
    bool? isVerified,
    DateTime? createdAt,
  }) {
    return VehicleModel(
      id: id,
      driverId: driverId,
      type: type ?? this.type,
      plateNumber: plateNumber ?? this.plateNumber,
      model: model ?? this.model,
      color: color ?? this.color,
      insuranceUrl: insuranceUrl ?? this.insuranceUrl,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // ==========================
  // HELPERS (BUSINESS LOGIC)
  // ==========================
  bool get isComplete =>
      (model?.isNotEmpty ?? false) &&
          (color?.isNotEmpty ?? false) &&
          (insuranceUrl?.isNotEmpty ?? false);

  bool get isReadyForRides => isVerified && isComplete;

  String get displayName =>
      (model?.isNotEmpty ?? false)
          ? '$model ($plateNumber)'
          : '${type.name.toUpperCase()} ($plateNumber)';

  String get displayColor => color ?? 'Non spécifié';

  // ==========================
  // PRIVATE HELPERS
  // ==========================
  static VehicleType _typeFromString(String? value) {
    switch (value) {
      case 'moto':
        return VehicleType.moto;
      case 'car':
        return VehicleType.car;
      case 'van':
        return VehicleType.van;
      default:
        return VehicleType.taxi;
    }
  }

  @override
  List<Object?> get props => [
    id,
    driverId,
    type,
    plateNumber,
    model,
    color,
    createdAt,
    insuranceUrl,
    isVerified,
  ];
}
