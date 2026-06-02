import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/db/provider/provider.dart';
import 'package:flutter_drift_db/features/transaction/data/datasource/transaction_data_source.dart';
import 'package:flutter_drift_db/features/transaction/data/repository/transaction_repo_impl.dart';
import 'package:flutter_drift_db/features/transaction/domain/repository/transaction_repo.dart';
import 'package:flutter_drift_db/features/transaction/provider/notifier/transaction_notifier.dart';
import 'package:flutter_drift_db/features/transaction/provider/state/transaction_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userTransactionProvider = StreamProvider.family<List<Transaction>, int>((
  ref,
  userId,
) {
  return ref.watch(transactionRepoProvider).watchUserTransactions(userId);
});

final transactionDataSourceProvider = Provider<TransactionDataSource>(
  (ref) => TransactionDataSourceImpl(
    transactionsDao: ref.watch(transactionDaoProvider),
  ),
);

final transactionRepoProvider = Provider<TransactionRepo>(
  (ref) => TransactionRepoImpl(
    transactionDataSource: ref.watch(transactionDataSourceProvider),
  ),
);

final transactionNotifierProvider =
    StateNotifierProvider<TransactionNotifier, TransactionState>((ref) {
      return TransactionNotifier(repo: ref.watch(transactionRepoProvider));
    });
