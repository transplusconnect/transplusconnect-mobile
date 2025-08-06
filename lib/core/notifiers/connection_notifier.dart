import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/providers.dart';
import '../utils/app_func.dart';

class ConnectionNotifier extends StateNotifier<bool> {
  Ref ref;
  ConnectionNotifier({required this.ref}) : super(true);

  Future<bool> getConnectionState() async {
    final controller = ref.read(connectionController);
    bool hasConnected = await controller.checkConnection();
    logd("############ INTERNET STATE ################");
    logd("#                                          #");
    logd("#    User has connected : $hasConnected    #");
    logd("#                                          #");
    logd("############################################");
    state = hasConnected;
    return hasConnected;
  }
}
