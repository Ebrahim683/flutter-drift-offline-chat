import 'package:flutter_drift_db/core/db/provider/provider.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/core/services/sync_service/sync_service.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final syncServiceProvider = Provider<SyncService>((ref) {
  final messageDao = ref.watch(messageDaoProvider);
  final chatRepository = ref.watch(chatRepositoryProvider);
  final socketService = ref.watch(socketServiceProvider);
  return SyncService(
    messagesDao: messageDao,
    chatRepository: chatRepository,
    socketService: socketService,
  );
});
