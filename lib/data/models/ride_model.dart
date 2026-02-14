import 'package:equatable/equatable.dart';

enum RideStatus { pending, accepted, ongoing, completed, cancelled }

class RideModel extends Equatable {
  final String id;
  final String passengerId;
  final String? driverId;
  final RideStatus status;

  final double pickupLat;
  final double pickupLng;
  final String? pickupAddress;

  final double dropoffLat;
  final double dropoffLng;
  final String? dropoffAddress;

  final double priceEstimate;
  final double? priceFinal;

  final DateTime createdAt;
  final DateTime? acceptedAt;
  final DateTime? completedAt;
  final DateTime? cancelledAt;

  const RideModel({
    required this.id,
    required this.passengerId,
    this.driverId,
    required this.status,
    required this.pickupLat,
    required this.pickupLng,
    this.pickupAddress,
    required this.dropoffLat,
    required this.dropoffLng,
    this.dropoffAddress,
    required this.priceEstimate,
    this.priceFinal,
    required this.createdAt,
    this.acceptedAt,
    this.completedAt,
    this.cancelledAt,
  });

  // ==========================
  // FROM JSON
  // ==========================
  factory RideModel.fromJson(Map<String, dynamic> json) {
    return RideModel(
      id: json['id'] ?? '',
      passengerId: json['passenger_id'] ?? '',
      driverId: json['driver_id'],
      status: _statusFromString(json['status']),
      pickupLat: (json['pickup_lat'] ?? 0.0).toDouble(),
      pickupLng: (json['pickup_lng'] ?? 0.0).toDouble(),
      pickupAddress: json['pickup_address'],
      dropoffLat: (json['dropoff_lat'] ?? 0.0).toDouble(),
      dropoffLng: (json['dropoff_lng'] ?? 0.0).toDouble(),
      dropoffAddress: json['dropoff_address'],
      priceEstimate: (json['price_estimate'] ?? 0.0).toDouble(),
      priceFinal: json['price_final']?.toDouble(),
      createdAt: _parseDate(json['created_at']) ?? DateTime.now(),
      acceptedAt: _parseDate(json['accepted_at']),
      completedAt: _parseDate(json['completed_at']),
      cancelledAt: _parseDate(json['cancelled_at']),
    );
  }

  // ==========================
  // TO JSON
  // ==========================
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'passenger_id': passengerId,
      'driver_id': driverId,
      'status': status.name,
      'pickup_lat': pickupLat,
      'pickup_lng': pickupLng,
      'pickup_address': pickupAddress,
      'dropoff_lat': dropoffLat,
      'dropoff_lng': dropoffLng,
      'dropoff_address': dropoffAddress,
      'price_estimate': priceEstimate,
      'price_final': priceFinal,
      'created_at': createdAt.toIso8601String(),
      'accepted_at': acceptedAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'cancelled_at': cancelledAt?.toIso8601String(),
    };
  }

  // ==========================
  // COPY WITH
  // ==========================
  RideModel copyWith({
    String? driverId,
    RideStatus? status,
    double? priceFinal,
    DateTime? acceptedAt,
    DateTime? completedAt,
    DateTime? cancelledAt,
  }) {
    return RideModel(
      id: id,
      passengerId: passengerId,
      driverId: driverId ?? this.driverId,
      status: status ?? this.status,
      pickupLat: pickupLat,
      pickupLng: pickupLng,
      pickupAddress: pickupAddress,
      dropoffLat: dropoffLat,
      dropoffLng: dropoffLng,
      dropoffAddress: dropoffAddress,
      priceEstimate: priceEstimate,
      priceFinal: priceFinal ?? this.priceFinal,
      createdAt: createdAt,
      acceptedAt: acceptedAt ?? this.acceptedAt,
      completedAt: completedAt ?? this.completedAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
    );
  }

  // ==========================
  // BUSINESS HELPERS
  // ==========================
  Map<String, double> get pickupLocation =>
      {'lat': pickupLat, 'lng': pickupLng};

  Map<String, double> get dropoffLocation =>
      {'lat': dropoffLat, 'lng': dropoffLng};

  bool get hasDriver =>
      driverId != null && driverId!.isNotEmpty;

  bool get isPending => status == RideStatus.pending;
  bool get isAccepted => status == RideStatus.accepted;
  bool get isOngoing => status == RideStatus.ongoing;
  bool get isCompleted => status == RideStatus.completed;
  bool get isCancelled => status == RideStatus.cancelled;

  bool get isActive =>
      isPending || isAccepted || isOngoing;

  double get displayPrice =>
      priceFinal ?? priceEstimate;

  String get statusLabel {
    switch (status) {
      case RideStatus.accepted:
        return "Chauffeur assigné";
      case RideStatus.ongoing:
        return "En cours";
      case RideStatus.completed:
        return "Terminée";
      case RideStatus.cancelled:
        return "Annulée";
      default:
        return "En attente";
    }
  }

  // ==========================
  // PRIVATE HELPERS
  // ==========================
  static RideStatus _statusFromString(String? value) {
    return RideStatus.values.firstWhere(
          (e) => e.name == value,
      orElse: () => RideStatus.pending,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    return DateTime.tryParse(value.toString());
  }

  @override
  List<Object?> get props => [
    id,
    passengerId,
    driverId,
    status,
    pickupLat,
    pickupLng,
    pickupAddress,
    dropoffLat,
    dropoffLng,
    dropoffAddress,
    priceEstimate,
    priceFinal,
    createdAt,
    acceptedAt,
    completedAt,
    cancelledAt,
  ];
}
