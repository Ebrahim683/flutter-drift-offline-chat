import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _AuthInitialState;
  const factory AuthState.loading() = _AuthLoadingState;
  const factory AuthState.login({required User user}) = _AuthLoginSuccessState;
  const factory AuthState.remoteLoginSuccess({required AuthResponse response}) =
      _AuthRemoteLoginSuccessState;
  const factory AuthState.remoteRegisterSuccess({required AuthResponse response}) =
      _AuthRemoteRegisterSuccessState;
  const factory AuthState.register({required int userId}) =
      _AuthRegisterSuccessState;
  const factory AuthState.users({required List<User> users}) =
      _AuthUsersSuccessState;
  const factory AuthState.error({required String message}) = _AuthErrorState;
}
