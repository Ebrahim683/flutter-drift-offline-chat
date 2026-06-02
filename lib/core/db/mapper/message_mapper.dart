import 'package:drift/drift.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';

extension MessageMapper on Message {
  ChatMessage toDomain() => ChatMessage(
    messageId: messageId,
    tempId: tempId,
    roomId: roomId,
    senderId: senderId,
    senderName: senderName,
    content: content,
    createdAt: createdAt,
    status: status,
  );
}

extension ChatMessageMapper on ChatMessage {
  MessagesCompanion toCompanion() => MessagesCompanion.insert(
    messageId: messageId != null ? Value(messageId) : const Value(null),
    tempId: tempId ?? '',
    roomId: roomId ?? '',
    senderId: senderId ?? '',
    senderName: senderName ?? '',
    content: content ?? '',
    status: status,
    createdAt: Value(createdAt ?? DateTime.now()),
  );
}
