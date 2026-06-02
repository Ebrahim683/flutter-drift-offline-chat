import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/core/services/socket/socket_service.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:flutter_drift_db/features/chat/domain/repository/chat_repository.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/state/chat_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatNotifier extends StateNotifier<ChatState> {
  final Ref ref;
  final SocketService socket;
  final ChatRepository chatRepository;
  ChatNotifier({
    required this.socket,
    required this.chatRepository,
    required this.ref,
  }) : super(ChatState(messages: []));

  String? _currentRoomId;

  Future<void> getMessages({required String roomId}) async {
    state = state.copyWith(isLoadingMore: true, error: null);
    final result = await chatRepository.getMessages(roomId: roomId);
    result.fold(
      (messages) {
        state = state.copyWith(messages: messages, isLoadingMore: false);
        print(state.messages.length);
      },
      (failure) {
        print(failure.message);
        state = state.copyWith(isLoadingMore: false, error: failure.message);
      },
    );
  }

  Future<void> connect(String name) async {
    socket.onConnect(() {
      requestChatList();
      socket.onMessageReceived((data) {
        print('📨 Message received: $data'); // ← debug
        _handleMessageReceive(data);
      });
    });
    ref.listen(socketConnectionStatusProvider, (previous, next) {
      next.whenData((isConnected) {
        if (isConnected && _currentRoomId != null) {
          joinRoom(_currentRoomId!);
        }
      });
    });
    await socket.connect(name);
  }

  void joinRoom(String roomId) {
    _currentRoomId = roomId;
    socket.joinRoom(roomId);
  }

  Future<void> sendMessage(ChatMessage message) async {
    final pendingMessage = message.copyWith(status: MessageStatus.pending);
    state = state.copyWith(messages: [...state.messages, pendingMessage]);
    await chatRepository.saveMessage(pendingMessage);
    await Future.delayed(const Duration(milliseconds: 100));

    final Map<String, dynamic> data = {
      "roomId": message.roomId,
      "content": message.content,
      "tempId": message.tempId,
      "senderName": message.senderName,
      "senderId": message.senderId,
    };
    // socket.sendMessage(data);
    chatRepository.sendMessage(messageRequest: data);
  }

  void _handleMessageReceive(dynamic data) {
    try {
      final mapData = data as Map<String, dynamic>;
      final mapMessage = mapData['data'];
      final message = ChatMessage.fromJson(mapMessage);

      final index = state.messages.indexWhere(
        (element) => element.tempId == message.tempId,
      );

      if (index != -1) {
        final updatedMessages = [...state.messages];
        updatedMessages[index] = message.copyWith(status: MessageStatus.sent);
        state = state.copyWith(messages: updatedMessages);
        chatRepository.updateMessageStatus(
          roomId: message.roomId!,
          tempId: message.tempId!,
          status: MessageStatus.sent,
          messageId: message.messageId,
        );
      } else {
        final receivedMessage = message.copyWith(status: MessageStatus.sent);
        state = state.copyWith(messages: [...state.messages, receivedMessage]);
        chatRepository.saveMessage(receivedMessage);
      }
    } catch (e) {
      print('❌ Parse message error: $e');
      state = state.copyWith(error: 'Failed to parse message');
    }
  }

  void requestChatList() {
    socket.requestForChatList();
  }

  void disconnect() {
    socket.disconnect();
  }

  void handleAppResumed() {
    socket.handleAppResumed();
  }

  void handleAppPaused() {
    socket.handleAppPaused();
  }
}
