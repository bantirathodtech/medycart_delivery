import 'package:connectivity_plus/connectivity_plus.dart';

import '../network_adapter.dart';

class MobileNetworkAdapter implements NetworkAdapter {
  final Connectivity _connectivity = Connectivity();
  Stream<NetworkStatus>? _statusStream;

  @override
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }

  @override
  Future<void> initialize() async {
    await _connectivity.checkConnectivity();
  }

  @override
  Stream<NetworkStatus> get onStatusChanged {
    _statusStream ??= _connectivity.onConnectivityChanged.map((result) {
      return result == ConnectivityResult.none
          ? NetworkStatus.disconnected
          : NetworkStatus.connected;
    });
    return _statusStream!;
  }
}
