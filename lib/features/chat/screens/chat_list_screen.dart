import 'package:flutter/material.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen> {
  Future<void> connectSocket() async {
    final userName = ref.read(localStorageProvider).getActiveUserName() ?? '';
    await ref.read(chatProvider.notifier).connect(userName);
  }

  @override
  void initState() {
    super.initState();
    connectSocket();
    ref.read(chatListProvider.notifier);
  }

  @override
  Widget build(BuildContext context) {
    final localStorage = ref.watch(localStorageProvider);
    final activeEmail = localStorage.getActiveUserEmail() ?? 'No Email';
    // final chatListState = ref.watch(chatListProvider);
    final chatListState = ref.watch(chatRoomStreamProvider);
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Conversations',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await localStorage.clearAll();
              if (context.mounted) {
                context.pushReplacement('/login');
              }
            },
          ),
        ],
      ),
      body: chatListState.maybeWhen(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, s) => Center(child: Text(error.toString())),
        data: (chatRooms) {
          if (chatRooms.isEmpty) {
            return const Center(
              child: Text(
                'No conversations yet.\nStart a new chat!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: chatRooms.length,
            itemBuilder: (context, index) {
              final room = chatRooms[index];
              final otherUserName = room.otherMembers.firstWhere(
                (element) => element.email != activeEmail,
              );
              final initial = otherUserName.name?.isNotEmpty == true
                  ? otherUserName.name![0].toUpperCase()
                  : '?';
              final color = Colors.primaries[index % Colors.primaries.length];
              return _buildChatItem(
                context,
                title: otherUserName.name ?? 'No name',
                subtitle: room.lastMessageContent ?? '',
                color: color,
                name: otherUserName.name ?? 'No name',
                roomId: room.roomId,
                initials: initial,
              );
            },
          );
        },
        orElse: () => Center(child: Text('Something went wrong')),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to Users screen
          context.pushNamed('/users');
        },
        child: const Icon(Icons.message),
      ),
    );
  }

  Widget _buildChatItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String initials,
    required Color color,
    required String name,
    required String roomId,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Text(
              initials,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey,
          ),
          onTap: () {
            context.pushNamed('/chat', extra: {'name': name, 'roomId': roomId});
          },
        ),
      ),
    );
  }
}
