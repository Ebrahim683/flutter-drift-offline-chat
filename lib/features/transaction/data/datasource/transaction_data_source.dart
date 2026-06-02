import 'dart:async';

import 'package:drift/drift.dart';
import 'package:flutter_drift_db/core/db/dao/transaction/transactions_dao.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/table/transaction_table.dart';

abstract class TransactionDataSource {
  FutureOr<int?> addTransaction({
    required int userId,
    required double amount,
    required TransactionType type,
    String? note,
  });

  Stream<List<Transaction>> watchUserTransactions(int userId);

  FutureOr<int?> deleteTransaction(int id);
}

class TransactionDataSourceImpl implements TransactionDataSource {
  final TransactionsDao transactionsDao;

  TransactionDataSourceImpl({required this.transactionsDao});
  @override
  FutureOr<int?> addTransaction({
    required int userId,
    required double amount,
    required TransactionType type,
    String? note,
  }) async {
    return await transactionsDao.insertTransaction(
      TransactionsCompanion(
        userId: Value(userId),
        amount: Value(amount),
        type: Value(type),
        note: Value(note),
      ),
    );
  }

  @override
  FutureOr<int?> deleteTransaction(int id) async {
    return await transactionsDao.deleteTransaction(id);
  }

  @override
  Stream<List<Transaction>> watchUserTransactions(int userId) {
    return transactionsDao.watchUserTransactions(userId);
  }
}
