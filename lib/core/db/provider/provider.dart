import 'package:flutter_drift_db/core/db/dao/message/message_dao.dart';
import 'package:flutter_drift_db/core/db/dao/transaction/transactions_dao.dart';
import 'package:flutter_drift_db/core/db/dao/user/user_dao.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final userDaoProvider = Provider<UserDao>((ref) {
  return ref.watch(appDatabaseProvider).userDao;
});

final transactionDaoProvider = Provider<TransactionsDao>((ref) {
  return ref.watch(appDatabaseProvider).transactionsDao;
});

final messageDaoProvider = Provider<MessageDao>((ref) {
  return ref.watch(appDatabaseProvider).messageDao;
});

final chatRoomDaoProvider = Provider((ref) {
  return ref.watch(appDatabaseProvider).chatRoomDao;
});
