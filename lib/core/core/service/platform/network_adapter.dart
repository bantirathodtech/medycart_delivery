import 'dart:async';

abstract class NetworkAdapter {
  Future<bool> get isConnected;
  Future<void> initialize();
  Stream<NetworkStatus> get onStatusChanged;
}

enum NetworkStatus { connected, disconnected }

// // lib/core/platform/network_adapter.dart
// import 'dart:io';
//
// import 'package:connectivity_plus/connectivity_plus.dart';
//
// abstract class NetworkAdapter {
//   Future<bool> get isConnected;
//   Future<void> initialize();
// }
//
// // Mobile implementation
// class MobileNetworkAdapter implements NetworkAdapter {
//   @override
//   Future<bool> get isConnected async {
//     final result = await Connectivity().checkConnectivity();
//     return result != ConnectivityResult.none;
//   }
//
//   @override
//   Future<void> initialize() async {
//     // Mobile-specific initialization
//   }
// }
//
// // Web implementation
// class WebNetworkAdapter implements NetworkAdapter {
//   @override
//   Future<bool> get isConnected async {
//     try {
//       final result = await InternetAddress.lookup('google.com');
//       return result.isNotEmpty;
//     } catch (_) {
//       return false;
//     }
//   }
//
//   @override
//   Future<void> initialize() async {
//     // Web-specific initialization
//   }
// }
//
// // Factory to create appropriate adapter
// NetworkAdapter createNetworkAdapter() {
//   if (Platform.isAndroid || Platform.isIOS) {
//     return MobileNetworkAdapter();
//   } else {
//     return WebNetworkAdapter();
//   }
// }
//
// // Usage in network connectivity checker
// // final adapter = createNetworkAdapter();
// // await adapter.initialize();
// // final isConnected = await adapter.isConnected;
