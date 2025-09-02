import 'dart:async';
import 'dart:html' as html;

import '../network_adapter.dart';

class WebNetworkAdapter implements NetworkAdapter {
  @override
  Future<bool> get isConnected async {
    return html.window.navigator.onLine ?? false;
  }

  @override
  Future<void> initialize() async {
    // No special initialization needed for web
  }

  @override
  Stream<NetworkStatus> get onStatusChanged {
    final controller = StreamController<NetworkStatus>();

    html.window.onOnline.listen((_) {
      controller.add(NetworkStatus.connected);
    });

    html.window.onOffline.listen((_) {
      controller.add(NetworkStatus.disconnected);
    });

    return controller.stream;
  }
}
