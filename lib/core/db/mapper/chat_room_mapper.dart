import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart'
    as ChatRoomModel;

class ChatRoomMapper {
  // ─────────────────────────────────────────────
  // Model → Drift Companion (Write)
  // ─────────────────────────────────────────────
  static ChatRoomsCompanion toDrift(ChatRoomModel.ChatRoom room) {
    return ChatRoomsCompanion(
      roomId: Value(room.roomId),
      roomName: Value(room.roomName),
      isGroup: Value(room.isGroup),
      roomCreatedAt: Value(room.roomCreatedAt),
      lastMessageId: Value(room.lastMessageId),
      lastMessageContent: Value(room.lastMessageContent),
      lastMessageSenderId: Value(room.lastMessageSenderId),
      lastMessageSenderName: Value(room.lastMessageSenderName),
      lastMessageCreatedAt: Value(room.lastMessageCreatedAt),
      otherMembers: Value(
        room.otherMembers.isNotEmpty
            ? jsonEncode(room.otherMembers.map((m) => m.toJson()).toList())
            : null,
      ),
    );
  }

  // ─────────────────────────────────────────────
  // Drift Row → Model (Read)
  // ─────────────────────────────────────────────
  static ChatRoomModel.ChatRoom toDomain(ChatRoom row) {
    return ChatRoomModel.ChatRoom(
      roomId: row.roomId,
      roomName: row.roomName,
      isGroup: row.isGroup,
      roomCreatedAt: row.roomCreatedAt,
      lastMessageId: row.lastMessageId,
      lastMessageContent: row.lastMessageContent,
      lastMessageSenderId: row.lastMessageSenderId,
      lastMessageSenderName: row.lastMessageSenderName,
      lastMessageCreatedAt: row.lastMessageCreatedAt,
      otherMembers: _decodeMembers(row.otherMembers),
    );
  }

  // ─────────────────────────────────────────────
  // Helper — JSON string → List<ChatMember>
  // ─────────────────────────────────────────────
  static List<ChatRoomModel.ChatMember> _decodeMembers(String? json) {
    if (json == null || json.isEmpty) return [];

    try {
      final List<dynamic> list = jsonDecode(json);
      return list
          .map(
            (e) => ChatRoomModel.ChatMember.fromJson(e as Map<String, dynamic>),
          )
          .toList();
    } catch (e) {
      print('❌ Error decoding members: $e');
      return [];
    }
  }
}
