import 'package:drift/drift.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/table/chat_room_table.dart';

part 'chat_room_dao.g.dart';

@DriftAccessor(tables: [ChatRooms])
class ChatRoomDao extends DatabaseAccessor<AppDatabase>
    with _$ChatRoomDaoMixin {
  ChatRoomDao(super.db);

  Future<int> insertChatRoom(ChatRoomsCompanion chatRoom) async =>
      await into(chatRooms).insert(chatRoom, mode: InsertMode.replace);

  Stream<List<ChatRoom>> watchAllChatRooms() => select(chatRooms).watch();
}
