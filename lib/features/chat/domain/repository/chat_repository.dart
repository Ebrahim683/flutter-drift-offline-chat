import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:fpdart/fpdart.dart';

abstract class ChatRepository {
  Future<Either<List<ChatMessage>, Failure>> getMessages({
    required String roomId,
  });

  Future<Either<ChatMessage, Failure>> sendMessage({
    required Map<String, dynamic> messageRequest,
  });

  Future<void> saveMessage(ChatMessage message);

  Future<void> updateMessageStatus({
    required String roomId,
    required String tempId,
    required MessageStatus status,
    String? messageId,
  });

  Future<void> deleteMessage(String messageId);
}
