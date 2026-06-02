import 'dart:async';

import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/table/transaction_table.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class TransactionRepo {
  FutureOr<Either<Failure, int?>> addTransaction({
    required int userId,
    required double amount,
    required TransactionType type,
    String? note,
  });

  Stream<List<Transaction>> watchUserTransactions(int userId);

  FutureOr<Either<Failure, int?>> deleteTransaction(int id);
}
