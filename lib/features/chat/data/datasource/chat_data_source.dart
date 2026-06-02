import 'package:flutter_drift_db/core/error/failure.dart';
import 'package:flutter_drift_db/core/services/network/api_service.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:fpdart/fpdart.dart';

class ChatDataSource {
  final ApiService apiService;

  ChatDataSource({required this.apiService});

  Future<Either<List<ChatMessage>, Failure>> getMessages({
    required String roomId,
  }) async {
    try {
      final response = await apiService.get('/auth/messages/$roomId');
      
      final List<dynamic> messageJsonList;
      if (response is List) {
        messageJsonList = response;
      } else if (response is Map) {
        messageJsonList = (response['data'] ?? response['messages'] ?? []) as List<dynamic>;
      } else {
        messageJsonList = [];
      }

      final chatMessageList = messageJsonList
          .map((json) => ChatMessage.fromJson(json as Map<String, dynamic>))
          .toList();
      
      print('Retrieved ${chatMessageList.length} messages for room $roomId');
      return Left(chatMessageList);
    } catch (e) {
      return Right(ApiFailure(e.toString()));
    }
  }

  Future<Either<ChatMessage, Failure>> sendMessage({
    required Map<String, dynamic> messageRequest,
  }) async {
    try {
      final response = await apiService.post(
        '/auth/messages',
        data: messageRequest,
      );
      final result = response as Map<String, dynamic>;
      final data = result['data'] != null
          ? result['data'] as Map<String, dynamic>
          : result;
      return Left(ChatMessage.fromJson(data));
    } catch (e) {
      return Right(ApiFailure(e.toString()));
    }
  }
}
