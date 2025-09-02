// lib/core/network/connectivity.dart
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:universal_io/io.dart' as io;

/// Cross-platform network connectivity checker
/// Uses connectivity_plus for mobile and universal_io for web/desktop
abstract class NetworkConnectivity {
  static Future<bool> get isConnected async {
    try {
      // First check network status
      final connectivityResult = await (Connectivity().checkConnectivity());
      if (connectivityResult == ConnectivityResult.none) {
        return false;
      }

      // Then verify internet access
      final result = await io.InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
