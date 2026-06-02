import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/repository/auth_repo.dart';
import 'package:fpdart/fpdart.dart';

class RegisterUsecase {
  final AuthRepo authRepo;

  RegisterUsecase({required this.authRepo});

  Future<Either<Failure, int>> register({required UsersCompanion user}) async {
    final result = await authRepo.register(user: user);
    return result.fold(
      (l) {
        return Left(l);
      },
      (data) {
        return Right(data);
      },
    );
  }

  Future<Either<Failure, AuthResponse>> remoteRegister(
    RegisterRequest request,
  ) async {
    return await authRepo.remoteRegister(request);
  }
}
