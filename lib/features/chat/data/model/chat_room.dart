import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_room.freezed.dart';
part 'chat_room.g.dart';

Object? _readRoomId(Map json, String key) => json['roomId'] ?? json['id'];
Object? _readCreatedAt(Map json, String key) => json['roomCreatedAt'] ?? json['createdAt'];
Object? _readUserId(Map json, String key) => json['userId'] ?? json['id'];

@freezed
sealed class ChatRoom with _$ChatRoom {
  const factory ChatRoom({
    @JsonKey(name: 'roomId', readValue: _readRoomId) required String roomId,
    @JsonKey(name: 'roomName') String? roomName,
    @JsonKey(name: 'isGroup') @Default(false) bool isGroup,
    @JsonKey(name: 'roomCreatedAt', readValue: _readCreatedAt) DateTime? roomCreatedAt,
    @JsonKey(name: 'lastMessageId') String? lastMessageId,
    @JsonKey(name: 'lastMessageContent') String? lastMessageContent,
    @JsonKey(name: 'lastMessageSenderId') String? lastMessageSenderId,
    @JsonKey(name: 'lastMessageSenderName') String? lastMessageSenderName,
    @JsonKey(name: 'lastMessageCreatedAt') DateTime? lastMessageCreatedAt,
    @JsonKey(name: 'otherMembers') @Default([]) List<ChatMember> otherMembers,
  }) = _ChatRoom;

  factory ChatRoom.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomFromJson(json);
}

@freezed
sealed class ChatMember with _$ChatMember {
  const factory ChatMember({
    @JsonKey(name: 'userId', readValue: _readUserId) String? userId,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'email') String? email,
  }) = _ChatMember;

  factory ChatMember.fromJson(Map<String, dynamic> json) =>
      _$ChatMemberFromJson(json);
}
