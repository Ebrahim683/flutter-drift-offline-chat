import 'package:flutter_drift_db/core/services/network/api_service.dart';
import 'package:flutter_drift_db/features/auth/domain/models/login_models.dart';
import 'package:flutter_drift_db/features/auth/domain/models/system_user.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AuthRemoteDatasource {
  Future<AuthResponse> login(LoginRequest request);
  Future<AuthResponse> register(RegisterRequest request);
  Future<List<SystemUser>> getUsers();
  Future<ChatRoom> createDirectRoom(String recipientId);
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  final ApiService _apiService;

  AuthRemoteDatasourceImpl(this._apiService);

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    final result = await _apiService.post(
      '/auth/login',
      data: request.toJson(),
    ) as Map<String, dynamic>;

    final data = result['data'] != null
        ? result['data'] as Map<String, dynamic>
        : result;

    return AuthResponse.fromJson(data);
  }

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    final result = await _apiService.post(
      '/auth/register',
      data: request.toJson(),
    ) as Map<String, dynamic>;

    final data = result['data'] != null
        ? result['data'] as Map<String, dynamic>
        : result;

    return AuthResponse.fromJson(data);
  }

  @override
  Future<List<SystemUser>> getUsers() async {
    final result = await _apiService.get('/auth/users');
    final list = result is List
        ? result
        : (result['data'] != null ? result['data'] as List : result as List);
    return list
        .map((item) => SystemUser.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ChatRoom> createDirectRoom(String recipientId) async {
    final result = await _apiService.post(
      '/auth/rooms',
      data: {
        'type': 'direct',
        'recipientId': recipientId,
      },
    ) as Map<String, dynamic>;

    final data = result['data'] != null
        ? result['data'] as Map<String, dynamic>
        : result;

    return ChatRoom.fromJson(data);
  }
}

final authRemoteDatasourceProvider = Provider<AuthRemoteDatasource>((ref) {
  return AuthRemoteDatasourceImpl(ref.watch(apiServiceProvider));
});
