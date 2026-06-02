import 'package:drift/drift.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/table/message_table.dart';

part 'message_dao.g.dart';

@DriftAccessor(tables: [Messages])
class MessageDao extends DatabaseAccessor<AppDatabase> with _$MessageDaoMixin {
  MessageDao(super.db);

  Future<int> insertMessage(MessagesCompanion messageData) async {
    return into(messages).insert(messageData, mode: InsertMode.insertOrReplace);
  }

  Stream<List<Message>> watchRoomMessages(String roomId) {
    return (select(messages)
          ..where((tbl) => tbl.roomId.equals(roomId))
          ..orderBy([(m) => OrderingTerm.asc(m.createdAt)]))
        .watch();
  }

  Future<void> updateMessageStatus({
    required String tempId,
    required String roomId,
    required MessageStatus status,
    String? messageId,
  }) async {
    (update(messages)..where(
          (tbl) => tbl.tempId.equals(tempId) & tbl.roomId.equals(roomId),
        ))
        .write(
          MessagesCompanion(
            messageId: messageId != null ? Value(messageId) : const Value(null),
            status: Value(status),
          ),
        );
  }

  Future<int> deleteByMessageId(String messageId) =>
      (delete(messages)..where((m) => m.messageId.equals(messageId))).go();

  Future<List<Message>> getPendingMessages() => (select(
    messages,
  )..where((m) => m.status.equals(MessageStatus.pending.name))).get();

  Future<List<Message>> getFailedMessages() => (select(
    messages,
  )..where((m) => m.status.equals(MessageStatus.failed.name))).get();
}
