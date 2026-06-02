import 'package:flutter_drift_db/core/db/provider/provider.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_drift_db/features/auth/data/datasource/auth_data_source.dart';
import 'package:flutter_drift_db/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:flutter_drift_db/features/auth/data/repository/auth_repo_impl.dart';
import 'package:flutter_drift_db/features/auth/domain/repository/auth_repo.dart';
import 'package:flutter_drift_db/features/auth/domain/usecase/login_usecase.dart';
import 'package:flutter_drift_db/features/auth/domain/usecase/register_usecase.dart';
import 'package:flutter_drift_db/features/auth/provider/notifier/auth_notifier.dart';
import 'package:flutter_drift_db/features/auth/domain/models/system_user.dart';
import 'package:flutter_drift_db/features/auth/provider/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  return AuthDataSourceImpl(
    userDao: ref.watch(userDaoProvider),
    localStorageService: ref.watch(localStorageProvider),
  );
});

final authRepoProvider = Provider<AuthRepo>((ref) {
  return AuthRepoImpl(
    authDataSource: ref.watch(authDataSourceProvider),
    authRemoteDatasource: ref.watch(authRemoteDatasourceProvider),
  );
});

final loginUseCaseProvider = Provider<LoginUsecase>((ref) {
  return LoginUsecase(authRepo: ref.watch(authRepoProvider));
});

final registerUseCaseProvider = Provider<RegisterUsecase>((ref) {
  return RegisterUsecase(authRepo: ref.watch(authRepoProvider));
});

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(
    loginUsecase: ref.watch(loginUseCaseProvider),
    registerUsecase: ref.watch(registerUseCaseProvider),
    authRepo: ref.watch(authRepoProvider),
  ),
);

final usersProvider = StreamProvider((ref) {
  return ref.watch(userDaoProvider).watchAllUsers();
});

final remoteUsersProvider = FutureProvider.autoDispose<List<SystemUser>>((ref) async {
  final repo = ref.watch(authRepoProvider);
  final result = await repo.getUsers();
  return result.fold(
    (failure) => throw failure,
    (users) => users,
  );
});
