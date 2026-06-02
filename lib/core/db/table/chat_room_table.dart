import 'package:drift/drift.dart';

class ChatRooms extends Table {
  TextColumn get roomId => text()();

  TextColumn get roomName => text().nullable()();

  BoolColumn get isGroup => boolean().withDefault(Constant(false))();

  DateTimeColumn get roomCreatedAt => dateTime().nullable()();

  // Last message info
  TextColumn get lastMessageId => text().nullable()();

  TextColumn get lastMessageContent => text().nullable()();

  TextColumn get lastMessageSenderId => text().nullable()();

  TextColumn get lastMessageSenderName => text().nullable()();

  DateTimeColumn get lastMessageCreatedAt => dateTime().nullable()();

  
  TextColumn get otherMembers => text().nullable()();

  @override
  Set<Column> get primaryKey => {roomId};
}
