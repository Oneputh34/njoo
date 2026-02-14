import 'dart:async';
import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
//import 'package:workmanager/workmanager.dart';
//import '../database/app_database.dart';
import 'connectivity_service.dart';

/*class SyncService {
  final AppDatabase _db;
  final ConnectivityService _connectivity;
  Timer? _syncTimer;

  SyncService(this._db, this._connectivity) {
    _init();
  }

  void _init() {
    _connectivity.addListener(_onConnectivityChanged);
    _syncTimer = Timer.periodic(const Duration(minutes: 2), (_) {
      if (_connectivity.allowSync) syncPendingData();
    });
  }

  void _onConnectivityChanged() {
    if (_connectivity.isOnline) syncPendingData();
  }

  Future<void> syncPendingData() async {
    if (!_connectivity.isOnline) return;

    final pendingItems = await _db.getPendingSyncs();

    for (final item in pendingItems) {
      try {
        await _processSyncItem(item);
        await _db.markAsSynced(item.id);
      } catch (e) {
        await _db.incrementRetry(item.id, e.toString());
      }
    }
  }

  Future<void> _processSyncItem(SyncQueueItem item) async {
    final supabase = Supabase.instance.client;
    final payload = jsonDecode(item.payload) as Map<String, dynamic>;

    switch (item.operation) {
      case 'insert':
        await supabase.from(item.tableName).insert(payload);
        break;
      case 'update':
        await supabase.from(item.tableName).update(payload).eq('id', item.recordId);
        break;
      case 'delete':
        await supabase.from(item.tableName).delete().eq('id', item.recordId);
        break;
    }
  }

  Future<void> syncFromServer(String userId) async {
    if (!_connectivity.isOnline) return;

    final supabase = Supabase.instance.client;

    // Sync rides
    final rides = await supabase
        .from('rides')
        .select()
        .eq('passenger_id', userId)
        .order('created_at', ascending: false)
        .limit(50);

    for (final ride in rides) {
      await _db.cacheRide(LocalRide(
        id: ride['id'],
        passengerId: ride['passenger_id'],
        driverId: ride['driver_id'],
        status: ride['status'],
        pickupLat: ride['pickup_lat'].toDouble(),
        pickupLng: ride['pickup_lng'].toDouble(),
        pickupAddress: ride['pickup_address'],
        dropoffLat: ride['dropoff_lat'].toDouble(),
        dropoffLng: ride['dropoff_lng'].toDouble(),
        dropoffAddress: ride['dropoff_address'],
        priceEstimate: ride['price_estimate']?.toDouble(),
        priceFinal: ride['price_final']?.toDouble(),
        createdAt: DateTime.parse(ride['created_at']),
        updatedAt: DateTime.parse(ride['updated_at']),
        isSynced: true,
        isPending: false,
      ));
    }
  }

  void dispose() {
    _syncTimer?.cancel();
    _connectivity.removeListener(_onConnectivityChanged);
  }
}

// Background sync
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == 'backgroundSync') {
      final db = AppDatabase();
      final connectivity = ConnectivityService();
      final syncService = SyncService(db, connectivity);

      await syncService.syncPendingData();

      syncService.dispose();
      await db.close();
    }
    return Future.value(true);
  });
}

void initBackgroundSync() {
  Workmanager().initialize(callbackDispatcher);
  Workmanager().registerPeriodicTask(
    'sync-task',
    'backgroundSync',
    frequency: const Duration(minutes: 15),
    constraints: Constraints(networkType: NetworkType.connected),
  );
}*/