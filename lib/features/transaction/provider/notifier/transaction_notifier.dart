import 'dart:async';

import 'package:flutter_drift_db/core/db/table/transaction_table.dart';
import 'package:flutter_drift_db/features/transaction/domain/repository/transaction_repo.dart';
import 'package:flutter_drift_db/features/transaction/provider/state/transaction_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TransactionNotifier extends StateNotifier<TransactionState> {
  final TransactionRepo repo;
  TransactionNotifier({required this.repo}) : super(TransactionState());

  FutureOr<void> addTransaction({
    required int userId,
    required double amount,
    required TransactionType type,
    String? note,
  }) async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await repo.addTransaction(
        userId: userId,
        amount: amount,
        type: type,
      );
      result.fold(
        (l) {
          state = state.copyWith(isLoading: false, error: l.message);
        },
        (r) {
          state = state.copyWith(isLoading: false, success: true);
        },
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  FutureOr<void> deleteTransaction({required int id}) async {
    state = state.copyWith(isLoading: true);
    try {
      final result = await repo.deleteTransaction(id);
      result.fold(
        (l) {
          state = state.copyWith(isLoading: false, error: l.message);
        },
        (r) {
          state = state.copyWith(isLoading: false, success: true);
        },
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}
