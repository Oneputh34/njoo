import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_colors.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BookingScreen extends StatefulWidget {
  final String vehicleType; // 'taxi' ou 'moto'

  const BookingScreen({super.key, required this.vehicleType});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  List<Map<String, dynamic>> vehicles = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchVehicles();
  }

  Future<void> fetchVehicles() async {
    try {
      final query = Supabase.instance.client
          .from('vehicles')
      // ✅ Syntaxe correcte : nom_table!nom_colonne_fk(champs)
          .select('''
          *,
          profiles!driver_id(
            id,
            drivers(
              id,
              rating_avg,
              current_status
            )
          )
        ''')
          .eq('is_verified', true);

      if (widget.vehicleType == 'taxi') {
        query.eq('type', 'taxi');
      } else {
        query.eq('type', 'moto');
      }

      final response = await query.order('created_at', ascending: false);

      setState(() {
        vehicles = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (error) {
      print('Erreur détaillée: $error');
      setState(() => isLoading = false);
    }
  }

  // Prix selon la catégorie
  String getPrice(String type) {
    switch (type) {
      case 'Standard':
        return '1 500 FCFA';
      case 'Confort':
        return '2 500 FCFA';
      case 'Clim':
        return '3 500 FCFA';
      case 'Moto':
        return '1 000 FCFA';
      default:
        return '2 000 FCFA';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Column(
          children: [
            // 🟡 HEADER JAUNE
            Container(
              color: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const Expanded(
                    child: Text(
                      "Choisir un véhicule",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.my_location, color: Colors.black),
                  ),
                ],
              ),
            ),

            // 🗺️ GOOGLE MAP
            Expanded(
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: LatLng(5.3480, -4.0030), // Abidjan exemple
                  zoom: 14,
                ),
                myLocationEnabled: true,
                myLocationButtonEnabled: true,
                zoomControlsEnabled: false,
              ),
            ),


            // 📋 LISTE DES VÉHICULES
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : vehicles.isEmpty
                  ? const Center(child: Text("Aucun véhicule disponible"))
                  : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  final vehicle = vehicles[index];
                  final profile = vehicle['profiles'] ?? {};  // profiles au singulier
                  final driver = profile['drivers'] ?? {};     // drivers imbriqué

                  return _VehicleCard(
                    driverName: 'Chauffeur #${driver['id']?.toString().substring(0, 5) ?? 'N/A'}',
                    driverPhoto: null,
                    rating: driver['rating_avg'] ?? 0,
                    vehicleType: vehicle['type'],
                    model: vehicle['model'] ?? 'Modèle inconnu',
                    price: getPrice(vehicle['type']),
                    onBook: () => _bookVehicle(vehicle),
                  );
                  },
            ),
            ),
        ],
      ),
    ),
    );
  }

  void _bookVehicle(Map<String, dynamic> vehicle) {
    // TODO: Confirmer la réservation
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirmer"),
        content: Text("Réserver ${vehicle['type']} - ${vehicle['model']}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Envoyer la demande au chauffeur
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text("Confirmer", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}

// 🎨 CARTE DE VÉHICULE (style image)
class _VehicleCard extends StatelessWidget {
  final String driverName;
  final String? driverPhoto;
  final dynamic rating;
  final String vehicleType;
  final String model;
  final String price;
  final VoidCallback onBook;

  const _VehicleCard({
    required this.driverName,
    this.driverPhoto,
    required this.rating,
    required this.vehicleType,
    required this.model,
    required this.price,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // 👤 INFO CHAUFFEUR
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Photo chauffeur
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: driverPhoto != null ? NetworkImage(driverPhoto!) : null,
                  child: driverPhoto == null ? const Icon(Icons.person, color: Colors.grey) : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        driverName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "$rating% Smooth Ride",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                // Prix
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          // 🚗 IMAGE VÉHICULE (placeholder)
          Container(
            height: 120,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                vehicleType == 'Moto' ? Icons.motorcycle : Icons.directions_car,
                size: 60,
                color: Colors.grey[400],
              ),
            ),
          ),

          // 📋 INFO VÉHICULE + BOUTON
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "$model ($vehicleType)",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                          const SizedBox(width: 4),
                          Text(
                            "5 mins",
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Bouton Book Now (jaune)
                ElevatedButton(
                  onPressed: onBook,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    "Book Now",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}