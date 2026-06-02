// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_room_dao.dart';

// ignore_for_file: type=lint
mixin _$ChatRoomDaoMixin on DatabaseAccessor<AppDatabase> {
  $ChatRoomsTable get chatRooms => attachedDatabase.chatRooms;
  ChatRoomDaoManager get managers => ChatRoomDaoManager(this);
}

class ChatRoomDaoManager {
  final _$ChatRoomDaoMixin _db;
  ChatRoomDaoManager(this._db);
  $$ChatRoomsTableTableManager get chatRooms =>
      $$ChatRoomsTableTableManager(_db.attachedDatabase, _db.chatRooms);
}
