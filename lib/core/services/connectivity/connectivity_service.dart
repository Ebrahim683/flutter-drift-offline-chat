import 'package:connectivity_plus/connectivity_plus.dart';

abstract class ConnectivityService {
  Stream<bool> get connectionStatusStream;
  Future<bool> get isOnline;
}

class ConnectivityServiceImpl implements ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  @override
  Stream<bool> get connectionStatusStream {
    return _connectivity.onConnectivityChanged.asyncMap((results) async {
      final hasWifiOrMobile =
          results.contains(ConnectivityResult.wifi) ||
          results.contains(ConnectivityResult.mobile) ||
          results.contains(ConnectivityResult.ethernet);

      return hasWifiOrMobile;
    });
  }

  @override
  Future<bool> get isOnline async {
    final results = await _connectivity.checkConnectivity();

    final hasWifiOrMobile =
        results.contains(ConnectivityResult.wifi) ||
        results.contains(ConnectivityResult.mobile) ||
        results.contains(ConnectivityResult.ethernet);
    return hasWifiOrMobile;
  }
}
