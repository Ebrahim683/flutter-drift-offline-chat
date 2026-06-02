import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_state.freezed.dart';

@freezed
sealed class TransactionState with _$TransactionState {
  const factory TransactionState({
    @Default(false) bool isLoading,
    String? error,
    @Default(false) bool success,
    @Default(<Transaction>[]) List<Transaction> transactions,
  }) = _TransactionState;
}
