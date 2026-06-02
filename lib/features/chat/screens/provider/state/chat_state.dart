import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';

class ChatState {
  final List<ChatMessage> messages;
  final String? error;
  final bool hasMore;
  final bool isLoading;
  final bool isLoadingMore;

  ChatState({
    required this.messages,
    this.hasMore = true,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  ChatState copyWith({
    List<ChatMessage>? messages,
    String? error,
    bool? hasMore,
    bool? isLoading,
    bool? isLoadingMore,
  }) {
    return ChatState(
      messages: messages ?? this.messages,
      error: error ?? this.error,
      hasMore: hasMore ?? this.hasMore,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}
