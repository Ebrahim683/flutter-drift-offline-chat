// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatRoom _$ChatRoomFromJson(Map<String, dynamic> json) => _ChatRoom(
  roomId: _readRoomId(json, 'roomId') as String,
  roomName: json['roomName'] as String?,
  isGroup: json['isGroup'] as bool? ?? false,
  roomCreatedAt: _readCreatedAt(json, 'roomCreatedAt') == null
      ? null
      : DateTime.parse(_readCreatedAt(json, 'roomCreatedAt') as String),
  lastMessageId: json['lastMessageId'] as String?,
  lastMessageContent: json['lastMessageContent'] as String?,
  lastMessageSenderId: json['lastMessageSenderId'] as String?,
  lastMessageSenderName: json['lastMessageSenderName'] as String?,
  lastMessageCreatedAt: json['lastMessageCreatedAt'] == null
      ? null
      : DateTime.parse(json['lastMessageCreatedAt'] as String),
  otherMembers:
      (json['otherMembers'] as List<dynamic>?)
          ?.map((e) => ChatMember.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ChatRoomToJson(_ChatRoom instance) => <String, dynamic>{
  'roomId': instance.roomId,
  'roomName': instance.roomName,
  'isGroup': instance.isGroup,
  'roomCreatedAt': instance.roomCreatedAt?.toIso8601String(),
  'lastMessageId': instance.lastMessageId,
  'lastMessageContent': instance.lastMessageContent,
  'lastMessageSenderId': instance.lastMessageSenderId,
  'lastMessageSenderName': instance.lastMessageSenderName,
  'lastMessageCreatedAt': instance.lastMessageCreatedAt?.toIso8601String(),
  'otherMembers': instance.otherMembers,
};

_ChatMember _$ChatMemberFromJson(Map<String, dynamic> json) => _ChatMember(
  userId: _readUserId(json, 'userId') as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
);

Map<String, dynamic> _$ChatMemberToJson(_ChatMember instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'name': instance.name,
      'email': instance.email,
    };
