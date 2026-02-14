import 'package:flutter/material.dart';
//import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
//import '../services/connectivity_service.dart';

/*class OfflineIndicator extends StatelessWidget {
  const OfflineIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityService>(
      builder: (context, connectivity, child) {
        if (connectivity.isOnline && !connectivity.isLowDataMode) {
          return const SizedBox.shrink();
        }

        return Container(
          width: double.infinity,
          color: connectivity.isOffline ? Colors.red : Colors.orange,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                connectivity.isOffline ? Icons.cloud_off : Icons.speed,
                size: 16,
                color: Colors.white,
              ),
              const SizedBox(width: 8),
              Text(
                connectivity.isOffline
                    ? 'Hors ligne - Données en attente'
                    : 'Mode économie de données',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}*/