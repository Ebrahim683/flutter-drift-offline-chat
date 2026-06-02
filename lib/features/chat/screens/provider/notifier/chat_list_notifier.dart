import 'package:flutter_drift_db/core/db/dao/chatroom/chat_room_dao.dart';
import 'package:flutter_drift_db/core/db/mapper/chat_room_mapper.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/core/services/socket/socket_service.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart'
    as ChatRoomModel;
import 'package:flutter_drift_db/features/chat/screens/provider/state/chat_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatListNotifier extends StateNotifier<ChatListState> {
  final Ref ref;
  final SocketService socket;
  final ChatRoomDao chatRoomDao;

  ChatListNotifier({
    required this.ref,
    required this.socket,
    required this.chatRoomDao,
  }) : super(ChatListState.initial()) {
    ref.listen(socketConnectionStatusProvider, (previous, next) {
      next.whenData((isConnected) {
        if (isConnected) {
          socket.onChatList((data) => handleOnChatList(data));
        }
      });
    });
  }

  Future<void> handleOnChatList(dynamic data) async {
    print('📤 Requesting chat list');
    final List<dynamic> chatList = data['data'] as List<dynamic>;
    final chatRooms = chatList
        .map((e) => ChatRoomModel.ChatRoom.fromJson(e as Map<String, dynamic>))
        .toList();
    await Future.forEach(chatRooms, (room) async {
      await chatRoomDao.insertChatRoom(ChatRoomMapper.toDrift(room));
    });
    state = ChatListState.success(chatRooms: chatRooms);
  }
}
