import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class LoginUsecase {
  final AuthRepo authRepo;

  LoginUsecase({required this.authRepo});

  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    return await authRepo.login(email: email, password: password);
  }

  Future<Either<Failure, AuthResponse>> remoteLogin(
    LoginRequest request,
  ) async {
    return await authRepo.remoteLogin(request);
  }
}
