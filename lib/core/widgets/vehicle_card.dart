import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class VehicleCard extends StatelessWidget {
  final String type;
  final String model;
  final String plateNumber;
  final String color;
  final bool isVerified;
  final VoidCallback onTap;

  const VehicleCard({
    super.key,
    required this.type,
    required this.model,
    required this.plateNumber,
    required this.color,
    required this.isVerified,
    required this.onTap,
  });

  IconData get _vehicleIcon {
    switch (type.toLowerCase()) {
      case 'moto':
      case 'motorcycle':
        return Icons.motorcycle;
      case 'van':
      case 'minibus':
        return Icons.airport_shuttle;
      case 'premium':
      case 'clim':
        return Icons.local_taxi;
      case 'standard':
      default:
        return Icons.directions_car;
    }
  }

  String get _estimatedPrice {
    switch (type.toLowerCase()) {
      case 'moto':
        return '1 000 FCFA';
      case 'standard':
        return '1 500 FCFA';
      case 'clim':
      case 'premium':
        return '2 500 FCFA';
      default:
        return '2 000 FCFA';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _vehicleIcon,
                  size: 35,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          type,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (isVerified) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.verified, size: 18, color: Colors.green[600]),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(model, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.palette, size: 14, color: Colors.grey[500]),
                        const SizedBox(width: 4),
                        Text(color, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                        const SizedBox(width: 12),
                        Icon(Icons.confirmation_number, size: 14, color: Colors.grey[500]),
                        const SizedBox(width: 4),
                        Text(plateNumber, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _estimatedPrice,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}