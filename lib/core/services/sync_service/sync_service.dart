import 'package:flutter_drift_db/core/db/dao/message/message_dao.dart';
import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/services/socket/socket_service.dart';
import 'package:flutter_drift_db/features/chat/domain/repository/chat_repository.dart';

class SyncService {
  final MessageDao _messagesDao;
  final ChatRepository _chatRepository;
  final SocketService _socketService;

  SyncService({
    required MessageDao messagesDao,
    required ChatRepository chatRepository,
    required SocketService socketService,
  }) : _messagesDao = messagesDao,
       _chatRepository = chatRepository,
       _socketService = socketService;

  Future<void> syncPendingMessages() async {
    try {
      print('🔄 Starting sync pending messages...');

      final isConnected = await _socketService.connectionStatusStream
          .firstWhere((connected) => connected == true)
          .timeout(const Duration(seconds: 10), onTimeout: () => false);

      if (!isConnected) {
        print('⚠️ Socket not connected within timeout');
        return;
      }

      final pendingMessages = await _messagesDao.getPendingMessages();
      final failedMessages = await _messagesDao.getFailedMessages();

      final toSync = [...pendingMessages, ...failedMessages];
      print('Found for sync: ${toSync.length}');
      if (toSync.isNotEmpty) {
        for (var message in toSync) {
          try {
            final Map<String, dynamic> messageRequest = {
              "roomId": message.roomId,
              "content": message.content,
              "tempId": message.tempId,
              "senderName": message.senderName,
              "senderId": message.senderId,
            };

            final result = await _chatRepository.sendMessage(
              messageRequest: messageRequest,
            );
            await result.fold(
              (l) async {
                await _messagesDao.updateMessageStatus(
                  messageId: l.messageId,
                  roomId: l.roomId!,
                  tempId: l.tempId!,
                  status: MessageStatus.sent,
                );
              },
              (r) async {
                await _messagesDao.updateMessageStatus(
                  roomId: message.roomId,
                  tempId: message.tempId,
                  status: MessageStatus.failed,
                );
              },
            );
            await Future.delayed(Duration(milliseconds: 100));
          } catch (e) {
            await _messagesDao.updateMessageStatus(
              roomId: message.roomId,
              tempId: message.tempId,
              status: MessageStatus.failed,
            );
          }
        }
      }

      print('✅ Sync completed');
    } catch (e) {
      print('❌ Sync error: $e');

      rethrow;
    }
  }
}
