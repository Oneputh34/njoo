import '../../core/database/app_database.dart';
//import '../../core/services/connectivity_service.dart';
//import '../../core/services/sync_service.dart';
import '../models/ride_model.dart';

/*class RideRepository {
  final AppDatabase _db;
  final ConnectivityService _connectivity;
  final SyncService _syncService;

  RideRepository(this._db, this._connectivity, this._syncService);

  Future<void> requestRide(RideModel ride) async {
    if (_connectivity.isOnline && !_connectivity.isSlowConnection) {
      // Online : envoi direct
      try {
        await _createRideOnServer(ride);
        // Cache locale pour historique
        await _cacheRide(ride.copyWith(isSynced: true));
      } catch (e) {
        // Fallback offline
        await _queueOffline(ride);
      }
    } else {
      // Offline : queue pour sync différé
      await _queueOffline(ride);
    }
  }

  Future<void> _createRideOnServer(RideModel ride) async {
    // Appel Supabase direct
  }

  Future<void> _cacheRide(RideModel ride) async {
    await _db.into(_db.rides).insertOnConflictUpdate(
      RidesCompanion(
        id: Value(ride.id),
        // ... mapping
      ),
    );
  }

  Future<void> _queueOffline(RideModel ride) async {
    await _db.queueRideRequest(
      Ride(
        id: ride.id,
        passengerId: ride.passengerId,
        status: 'requested',
        pickupLat: ride.pickupLat,
        pickupLng: ride.pickupLng,
        dropoffLat: ride.dropoffLat,
        dropoffLng: ride.dropoffLng,
        isPending: true,
        isSynced: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );
  }

  Future<List<RideModel>> getRideHistory() async {
    // Priorité au cache local (rapide)
    final localRides = await _db.select(_db.rides).get();

    // Sync en arrière-plan si online
    if (_connectivity.isOnline) {
      _syncService.syncFromServer();
    }

    return localRides.map((r) => RideModel.fromLocal(r)).toList();
  }
}*/