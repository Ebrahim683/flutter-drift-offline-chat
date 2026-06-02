import 'package:flutter_drift_db/core/db/mapper/chat_room_mapper.dart';
import 'package:flutter_drift_db/core/db/mapper/message_mapper.dart';
import 'package:flutter_drift_db/core/db/provider/provider.dart';
import 'package:flutter_drift_db/core/services/network/api_service.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/features/chat/data/datasource/chat_data_source.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_room.dart'
    as ChatRoomModel;
import 'package:flutter_drift_db/features/chat/data/repository/chat_repository_impl.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/notifier/chat_list_notifier.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/notifier/chat_notifier.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/state/chat_list_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final chatDataSourceProvider = Provider((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return ChatDataSource(apiService: apiService);
});

final chatRepositoryProvider = Provider((ref) {
  final chatDataSource = ref.watch(chatDataSourceProvider);
  final messageDao = ref.watch(messageDaoProvider);
  return ChatRepositoryImpl(
    chatDataSource: chatDataSource,
    messageDao: messageDao,
  );
});
final chatProvider = StateNotifierProvider((ref) {
  final socket = ref.watch(socketServiceProvider);
  final chatRepository = ref.watch(chatRepositoryProvider);
  return ChatNotifier(socket: socket, chatRepository: chatRepository, ref: ref);
});

final chatMessageProvider = StreamProvider.family<List<ChatMessage>, String>((
  ref,
  roomId,
) {
  final messageDao = ref.watch(messageDaoProvider);
  return messageDao
      .watchRoomMessages(roomId)
      .map(
        (driftMessages) => driftMessages
            .map((driftMessage) => driftMessage.toDomain())
            .toList(),
      );
});

final chatListProvider = StateNotifierProvider<ChatListNotifier, ChatListState>(
  (ref) {
    final notifier = ChatListNotifier(
      ref: ref,
      socket: ref.watch(socketServiceProvider),
      chatRoomDao: ref.watch(chatRoomDaoProvider),
    );

    return notifier;
  },
);

final chatRoomStreamProvider = StreamProvider<List<ChatRoomModel.ChatRoom>>((
  ref,
) {
  return ref
      .watch(chatRoomDaoProvider)
      .watchAllChatRooms()
      .map(
        (driftChatRooms) => driftChatRooms
            .map((driftChatRoom) => ChatRoomMapper.toDomain(driftChatRoom))
            .toList(),
      );
});
