import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/vehicle_model.dart';

class RideService {

  final supabase = Supabase.instance.client;

  Future<List<VehicleModel>> getVehicles() async {
    final response = await supabase
        .from('vehicles')
        .select()
        .eq('is_active', true);

    return (response as List)
        .map((json) => VehicleModel.fromJson(json))
        .toList();
  }
}
