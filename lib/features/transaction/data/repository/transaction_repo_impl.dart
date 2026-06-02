import 'dart:async';

import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/table/transaction_table.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/transaction/data/datasource/transaction_data_source.dart';
import 'package:flutter_drift_db/features/transaction/domain/repository/transaction_repo.dart';
import 'package:fpdart/fpdart.dart';

class TransactionRepoImpl implements TransactionRepo {
  final TransactionDataSource transactionDataSource;

  TransactionRepoImpl({required this.transactionDataSource});

  @override
  FutureOr<Either<Failure, int?>> addTransaction({
    required int userId,
    required double amount,
    required TransactionType type,
    String? note,
  }) async {
    try {
      final result = await transactionDataSource.addTransaction(
        userId: userId,
        amount: amount,
        type: type,
      );
      return Right(result);
    } catch (e) {
      rethrow;
    }
  }

  @override
  FutureOr<Either<Failure, int?>> deleteTransaction(int id) async {
    try {
      final result = await transactionDataSource.deleteTransaction(id);
      return Right(result);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<List<Transaction>> watchUserTransactions(int userId) {
    return transactionDataSource.watchUserTransactions(userId);
  }
}
