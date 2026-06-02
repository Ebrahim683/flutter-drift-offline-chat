import 'package:flutter_drift_db/core/services/socket/socket_service.dart';
import 'package:flutter_drift_db/core/services/socket/socket_service_impl.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final socketServiceProvider = Provider<SocketService>(
  (ref) =>
      SocketServiceImpl(localStorageService: ref.watch(localStorageProvider)),
);

final socketConnectionStatusProvider = StreamProvider<bool>((ref) {
  final socketService = ref.watch(socketServiceProvider);
  return socketService.connectionStatusStream;
});
