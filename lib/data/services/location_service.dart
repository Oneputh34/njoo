//import 'package:geolocator/geolocator.dart';
import 'package:flutter/foundation.dart';

/*class LocationService extends ChangeNotifier {
  bool _isTracking = false;
  Stream<Position>? _positionStream;

  bool get isTracking => _isTracking;

  // Démarrer le tracking uniquement pendant une course
  Future<void> startRideTracking() async {
    if (_isTracking) return;

    // Vérifier permissions
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    // Configuration haute précision pour la course
    const locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10, // Mise à jour tous les 10m
    );

    _positionStream = Geolocator.getPositionStream(locationSettings: locationSettings);
    _isTracking = true;
    notifyListeners();

    // Envoyer positions au serveur (ou stocker localement si offline)
    _positionStream!.listen((position) {
      _onPositionUpdate(position);
    });
  }

  void _onPositionUpdate(Position position) async {
    // TODO: Envoyer à Supabase ou stocker localement
    // Optimisation : batcher les envois toutes les 30s ou 100m
  }

  // Arrêter le tracking (fin de course)
  Future<void> stopRideTracking() async {
    _isTracking = false;
    _positionStream = null;
    notifyListeners();

    // Dernière position
    await Geolocator.getCurrentPosition();
  }

  // Récupérer position ponctuelle (basse consommation)
  Future<Position?> getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.low, // Économie batterie
    );
  }
}*/