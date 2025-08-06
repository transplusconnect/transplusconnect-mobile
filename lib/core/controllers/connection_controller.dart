
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/config/providers.dart';

class ConnectionController {
  Ref ref;

  ConnectionController(this.ref);

  Future<bool> checkConnection() async {
    bool connectivity = true;
    connectivity = await ref.read(connectionController).checkConnection();
    return connectivity;
  }
}
