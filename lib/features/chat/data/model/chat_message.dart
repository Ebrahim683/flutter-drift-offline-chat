import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message.freezed.dart';
part 'chat_message.g.dart';

@freezed
sealed class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    @JsonKey(name: 'messageId') String? messageId,
    @JsonKey(name: 'tempId') String? tempId,
    @JsonKey(name: 'roomId') String? roomId,
    @JsonKey(name: 'senderId') String? senderId,
    @JsonKey(name: 'senderName') String? senderName,
    @JsonKey(name: 'content') String? content,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @Default(MessageStatus.sent) MessageStatus status,
  }) = _ChatMessage;

  factory ChatMessage.fromJson(Map<String, dynamic> json) =>
      _$ChatMessageFromJson(json);
}
