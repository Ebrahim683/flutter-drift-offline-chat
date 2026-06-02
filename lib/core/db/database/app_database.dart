import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_drift_db/core/db/dao/chatroom/chat_room_dao.dart';
import 'package:flutter_drift_db/core/db/dao/message/message_dao.dart';
import 'package:flutter_drift_db/core/db/dao/transaction/transactions_dao.dart';
import 'package:flutter_drift_db/core/db/dao/user/user_dao.dart';
import 'package:flutter_drift_db/core/db/table/categories_table.dart';
import 'package:flutter_drift_db/core/db/table/chat_room_table.dart';
import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/db/table/transaction_table.dart';
import 'package:flutter_drift_db/core/db/table/user_table.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Users, Transactions, Categories, Messages, ChatRooms],
  daos: [UserDao, TransactionsDao, MessageDao, ChatRoomDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {
      if (from < 3) await m.createTable(transactions);
      if (from < 4) await m.addColumn(users, users.phone);
      if (from < 5) await m.createTable(categories);
      if (from < 9) {
        await m.createTable(messages);
      }
      if (from < 10) {
        await m.createTable(chatRooms);
      }
      if (from < 11) {
        await m.deleteTable(chatRooms.actualTableName);
        await m.createTable(chatRooms);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'app.db'));
    return NativeDatabase.createInBackground(file);
  });
}
