import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_colors.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> rides = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchRides();
  }

  Future<void> fetchRides() async {
    try {
      final userId = Supabase.instance.client.auth.currentUser?.id;
      final response = await Supabase.instance.client.from('rides').select().eq('passengerId', userId ?? '').order('createdAt', ascending: false);
      setState(() {
        rides = List<Map<String, dynamic>>.from(response);
        isLoading = false;
      });
    } catch (error) {
      setState(() => isLoading = false);
      rides = _getMockRides();
    }
  }

  List<Map<String, dynamic>> _getMockRides() {
    return [
      {'date': 'Hier à 14:30', 'status': 'Terminée', 'from': 'Pharmacie Cité U', 'to': 'U\'niv', 'price': 3500, 'vehicleType': 'Moto'},
      {'date': '15 Mai 2024', 'status': 'Terminée', 'from': 'Pharmacie Cité U', 'to': 'Marché', 'price': 3500, 'vehicleType': 'Moto'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back, color: AppColors.primary)),
        title: const Text("Historique", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: rides.length,
        itemBuilder: (context, index) => _RideCard(ride: rides[index]),
      ),
    );
  }
}

class _RideCard extends StatelessWidget {
  final Map<String, dynamic> ride;
  const _RideCard({required this.ride});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.cardDark, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(ride['date'], style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 12)),
            Text(ride['status'], style: TextStyle(color: ride['status'] == 'Terminée' ? Colors.green : Colors.red, fontSize: 12)),
          ]),
          const SizedBox(height: 12),
          Row(children: [
            Container(width: 50, height: 50, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.2), borderRadius: BorderRadius.circular(12)), child: Icon(ride['vehicleType'] == 'Moto' ? Icons.motorcycle : Icons.local_taxi, color: AppColors.primary)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(ride['from'], style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text("${ride['price']} FCFA", style: const TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold)),
            ])),
          ]),
        ],
      ),
    );
  }
}