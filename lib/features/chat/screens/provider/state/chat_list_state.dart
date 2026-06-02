import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_list_state.freezed.dart';

@freezed
class ChatListState with _$ChatListState {
  const factory ChatListState.initial() = _ChatListInitialState;
  const factory ChatListState.loading() = _ChatListLoadingState;
  const factory ChatListState.error(String? error) = _ChatListErrorState;
  const factory ChatListState.success({
    @Default(<ChatRoom>[]) List<ChatRoom> chatRooms,
  }) = _ChatListSuccessState;
}
