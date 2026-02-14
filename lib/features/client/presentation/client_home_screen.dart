import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'booking_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

class ClientHomeScreen extends StatefulWidget {
  const ClientHomeScreen({super.key});

  @override
  State<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends State<ClientHomeScreen> {
  int _currentIndex = 0;

  void _navigateToBooking(String vehicleType) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingScreen(vehicleType: vehicleType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 🟡 HEADER
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.only(top: 40, left: 20, right: 20, bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset('assets/logo.png', width: 50, height: 50),
                    const SizedBox(width: 10),
                    const Text("NJOO", style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.menu, color: Colors.black, size: 28)),
              ],
            ),
          ),

          // 🗺️ GOOGLE MAP
          Expanded(
            child: GoogleMap(
              initialCameraPosition: const CameraPosition(target: LatLng(5.3480, -4.0030), zoom: 14),
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              zoomControlsEnabled: false,
            ),
          ),

          // 📋 BOTTOM CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, -5))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildInputField(icon: Icons.location_on, color: AppColors.primary, hint: "Où allez-vous ?"),
                const SizedBox(height: 10),
                _buildInputField(icon: Icons.location_on, color: Colors.black, hint: "position actuelle ?"),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _navigateToBooking('taxi'),
                        icon: const Icon(Icons.local_taxi, size: 18),
                        label: const Text("Commander Taxi", style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _navigateToBooking('moto'),
                        icon: const Icon(Icons.motorcycle, size: 18),
                        label: const Text("Commander Moto", style: TextStyle(fontSize: 12)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // 🔲 NAVIGATION BAR - SANS currentIndex PROBLÉMATIQUE
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,  // ← TOUJOURS 0 sur la page d'accueil
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const HistoryScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Accueil"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Historique"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  Widget _buildInputField({required IconData icon, required Color color, required String hint}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey[300]!)),
      child: Row(children: [Icon(icon, color: color), const SizedBox(width: 10), Expanded(child: Text(hint, style: TextStyle(color: Colors.grey[600], fontSize: 16))), Icon(Icons.check_box_outline_blank, color: Colors.grey[400])]),
    );
  }
}