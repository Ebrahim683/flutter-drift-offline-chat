import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/auth/data/datasource/auth_data_source.dart';
import 'package:flutter_drift_db/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/models/system_user.dart';
import 'package:flutter_drift_db/features/auth/domain/models/token.dart';
import 'package:flutter_drift_db/features/auth/domain/repository/auth_repo.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart' as ChatRoomModel;
import 'package:fpdart/fpdart.dart';

class AuthRepoImpl implements AuthRepo {
  final AuthDataSource authDataSource;
  final AuthRemoteDatasource authRemoteDatasource;

  AuthRepoImpl({
    required this.authDataSource,
    required this.authRemoteDatasource,
  });

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await authDataSource.login(
        email: email,
        password: password,
      );
      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, int>> register({required UsersCompanion user}) async {
    try {
      final result = await authDataSource.register(user: user);
      return Right(result);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> remoteLogin(
    LoginRequest request,
  ) async {
    try {
      final response = await authRemoteDatasource.login(request);
      return Right(response);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AuthResponse>> remoteRegister(
    RegisterRequest request,
  ) async {
    try {
      final response = await authRemoteDatasource.register(request);
      return Right(response);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveToken({required String name, required String token}) async {
    try {
      await authDataSource.saveToken(name: name, token: token);
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Token?>> getToken(String name) async {
    try {
      final response = await authDataSource.getToken(name: name);
      return Right(response);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveActiveUserName(String name) async {
    try {
      await authDataSource.saveActiveUserName(name: name);
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveActiveUserId(String id) async {
    try {
      await authDataSource.saveActiveUserId(id: id);
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveActiveUserEmail(String email) async {
    try {
      await authDataSource.saveActiveUserEmail(email: email);
      return const Right(null);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SystemUser>>> getUsers() async {
    try {
      final response = await authRemoteDatasource.getUsers();
      return Right(response);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ChatRoomModel.ChatRoom>> createDirectRoom(String recipientId) async {
    try {
      final response = await authRemoteDatasource.createDirectRoom(recipientId);
      return Right(response);
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
