import 'package:flutter_drift_db/core/db/dao/message/message_dao.dart';
import 'package:flutter_drift_db/core/db/mapper/message_mapper.dart';
import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/chat/data/datasource/chat_data_source.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:flutter_drift_db/features/chat/domain/repository/chat_repository.dart';
import 'package:fpdart/fpdart.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatDataSource chatDataSource;
  final MessageDao messageDao;

  ChatRepositoryImpl({required this.chatDataSource, required this.messageDao});
  @override
  Future<Either<List<ChatMessage>, Failure>> getMessages({
    required String roomId,
  }) async {
    try {
      final result = await chatDataSource.getMessages(roomId: roomId);

      result.fold(
        (chatMessages) async {
          for (final chatMessage in chatMessages) {
            await messageDao.insertMessage(chatMessage.toCompanion());
          }
        },
        (r) {
          throw r;
        },
      );

      return result;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> deleteMessage(String messageId) async {
    try {
      await messageDao.deleteByMessageId(messageId);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> saveMessage(ChatMessage message) async {
    try {
      await messageDao.insertMessage(message.toCompanion());
    } catch (e) {
      print('❌ Error saving message: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateMessageStatus({
    required String roomId,
    required String tempId,
    required MessageStatus status,
    String? messageId,
  }) async {
    try {
      await messageDao.updateMessageStatus(
        roomId: roomId,
        tempId: tempId,
        status: status,
        messageId: messageId,
      );
    } catch (e) {
      print('❌ Error updating message status: $e');
      rethrow;
    }
  }

  @override
  Future<Either<ChatMessage, Failure>> sendMessage({
    required Map<String, dynamic> messageRequest,
  }) async {
    try {
      final result = await chatDataSource.sendMessage(
        messageRequest: messageRequest,
      );
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
