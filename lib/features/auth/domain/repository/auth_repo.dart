import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/models/system_user.dart';
import 'package:flutter_drift_db/features/auth/domain/models/token.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart'
    as ChatRoomModel;
import 'package:fpdart/fpdart.dart';

abstract class AuthRepo {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, int>> register({required UsersCompanion user});

  Future<Either<Failure, AuthResponse>> remoteLogin(LoginRequest request);
  Future<Either<Failure, AuthResponse>> remoteRegister(RegisterRequest request);
  Future<Either<Failure, void>> saveToken({
    required String name,
    required String token,
  });
  Future<Either<Failure, Token?>> getToken(String name);
  Future<Either<Failure, void>> saveActiveUserName(String name);
  Future<Either<Failure, void>> saveActiveUserId(String id);
  Future<Either<Failure, void>> saveActiveUserEmail(String email);
  Future<Either<Failure, List<SystemUser>>> getUsers();
  Future<Either<Failure, ChatRoomModel.ChatRoom>> createDirectRoom(
    String recipientId,
  );
}
