import 'dart:async';

import 'package:flutter_drift_db/core/db/dao/user/user_dao.dart';
import 'package:flutter_drift_db/core/db/database/app_database.dart';
import 'package:flutter_drift_db/core/services/storage/local_storage_service.dart';
import 'package:flutter_drift_db/features/auth/domain/models/token.dart';

abstract class AuthDataSource {
  Future<User> login({required String email, required String password});
  FutureOr<int> register({required UsersCompanion user});
  FutureOr<void> saveToken({required String name, required String token});
  FutureOr<Token?> getToken({required String name});
  FutureOr<void> saveActiveUserName({required String name});
  FutureOr<void> saveActiveUserId({required String id});
  FutureOr<void> saveActiveUserEmail({required String email});
}

class AuthDataSourceImpl implements AuthDataSource {
  final UserDao userDao;
  final LocalStorageService localStorageService;

  AuthDataSourceImpl({required this.userDao, required this.localStorageService});

  @override
  Future<User> login({required String email, required String password}) async {
    return await userDao
        .getUserByEmail(email)
        .then((value) {
          if (value != null) {
            return value;
          } else {
            throw Exception('User not found');
          }
        })
        .onError((error, stackTrace) {
          throw Exception(error.toString());
        });
  }

  @override
  FutureOr<int> register({required UsersCompanion user}) async {
    return await userDao
        .insertUser(user)
        .then((value) {
          return value;
        })
        .onError((error, stackTrace) {
          throw Exception(error.toString());
        });
  }

  @override
  FutureOr<void> saveToken({required String name, required String token}) async {
    try {
      await localStorageService.saveToken(name, token);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  @override
  FutureOr<Token?> getToken({required String name}) async {
    try {
      final tokenStr = localStorageService.getToken(name);
      if (tokenStr != null) {
        return Token(id: 1, name: name, token: tokenStr);
      }
      return null;
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  @override
  FutureOr<void> saveActiveUserName({required String name}) async {
    try {
      await localStorageService.saveActiveUserName(name);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  @override
  FutureOr<void> saveActiveUserId({required String id}) async {
    try {
      await localStorageService.saveActiveUserId(id);
    } catch (error) {
      throw Exception(error.toString());
    }
  }

  @override
  FutureOr<void> saveActiveUserEmail({required String email}) async {
    try {
      await localStorageService.saveActiveUserEmail(email);
    } catch (error) {
      throw Exception(error.toString());
    }
  }
}
