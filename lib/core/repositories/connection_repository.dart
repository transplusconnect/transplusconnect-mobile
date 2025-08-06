import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ConnectionRepository {
  Ref ref;

  ConnectionRepository(this.ref);

  Future<bool> checkConnection() async {
    Connectivity connectivity = Connectivity();
    var connectivityResult = await (connectivity.checkConnectivity());
    final useHasInternet = (connectivityResult.contains(ConnectivityResult.wifi,) || connectivityResult.contains(ConnectivityResult.mobile) || connectivityResult.contains(ConnectivityResult.ethernet));
    return useHasInternet;
  }
}
