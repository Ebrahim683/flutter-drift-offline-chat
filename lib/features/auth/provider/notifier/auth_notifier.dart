import 'package:flutter/foundation.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/repository/auth_repo.dart';
import 'package:flutter_drift_db/features/auth/domain/usecase/login_usecase.dart';
import 'package:flutter_drift_db/features/auth/domain/usecase/register_usecase.dart';
import 'package:flutter_drift_db/features/auth/provider/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUsecase loginUsecase;
  final RegisterUsecase registerUsecase;
  final AuthRepo authRepo;
  AuthNotifier({
    required this.loginUsecase,
    required this.registerUsecase,
    required this.authRepo,
  }) : super(AuthState.initial());

  Future<void> login({required String email, required String password}) async {
    state = AuthState.loading();

    final result = await loginUsecase.login(email: email, password: password);

    result.fold(
      (l) {
        state = AuthState.error(message: l.message);
      },
      (r) {
        state = AuthState.login(user: r);
      },
    );
  }

  Future<void> remoteLogin(LoginRequest request) async {
    state = AuthState.loading();

    final result = await loginUsecase.remoteLogin(request);

    result.fold(
      (l) {
        state = AuthState.error(message: l.message);
      },
      (response) async {
        await saveToken(
          name: response.user.name,
          token: response.token,
        );
        await authRepo.saveActiveUserName(response.user.name);
        await authRepo.saveActiveUserId(response.user.userId);
        await authRepo.saveActiveUserEmail(response.user.email);

        state = AuthState.remoteLoginSuccess(response: response);
      },
    );
  }

  Future<void> remoteRegister(RegisterRequest request) async {
    state = AuthState.loading();

    final result = await registerUsecase.remoteRegister(request);

    result.fold(
      (l) {
        state = AuthState.error(message: l.message);
      },
      (response) async {
        await saveToken(
          name: response.user.name,
          token: response.token,
        );
        await authRepo.saveActiveUserName(response.user.name);
        await authRepo.saveActiveUserId(response.user.userId);
        await authRepo.saveActiveUserEmail(response.user.email);

        state = AuthState.remoteRegisterSuccess(response: response);
      },
    );
  }

  Future<void> register({required UsersCompanion user}) async {
    state = AuthState.loading();

    final result = await registerUsecase.register(user: user);

    result.fold(
      (l) {
        state = AuthState.error(message: l.message);
      },
      (r) {
        state = AuthState.register(userId: r);
      },
    );
  }

  Future<void> saveToken({required String name, required String token}) async {
    final response = await authRepo.saveToken(name: name, token: token);
    debugPrint('Token saved: $response');
  }
}
