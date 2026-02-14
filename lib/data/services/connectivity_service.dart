import 'package:flutter/foundation.dart';
//import 'package:connectivity_plus/connectivity_plus.dart';

enum NetworkStatus { online, offline, slow }

/*class ConnectivityService extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  NetworkStatus _status = NetworkStatus.online;
  bool _isLowDataMode = false;

  NetworkStatus get status => _status;
  bool get isOnline => _status == NetworkStatus.online;
  bool get isOffline => _status == NetworkStatus.offline;
  bool get isSlowConnection => _status == NetworkStatus.slow;
  bool get isLowDataMode => _isLowDataMode;
  bool get allowSync => isOnline && !isLowDataMode;

  ConnectivityService() {
    _init();
  }

  void _init() async {
    _connectivity.onConnectivityChanged.listen(_updateStatus);
    final result = await _connectivity.checkConnectivity();
    _updateStatus(result);
  }

  void _updateStatus(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none)) {
      _status = NetworkStatus.offline;
    } else if (results.contains(ConnectivityResult.mobile)) {
      _status = NetworkStatus.slow;
    } else {
      _status = NetworkStatus.online;
    }
    notifyListeners();
  }

  void setLowDataMode(bool value) {
    _isLowDataMode = value;
    notifyListeners();
  }
}*/