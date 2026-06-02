import 'package:drift/drift.dart';

enum MessageStatus { pending, sent, failed }

class Messages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get messageId => text().nullable()();
  TextColumn get tempId => text().unique()();
  TextColumn get roomId => text()();
  TextColumn get senderId => text()();
  TextColumn get senderName => text()();
  TextColumn get content => text()();
  TextColumn get status => textEnum<MessageStatus>()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
