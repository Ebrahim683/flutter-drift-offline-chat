import 'package:flutter/material.dart';
import 'package:flutter_drift_db/core/db/table/message_table.dart';
import 'package:flutter_drift_db/core/services/socket/provider.dart';
import 'package:flutter_drift_db/core/services/storage/provider/provider.dart';
import 'package:flutter_drift_db/core/services/sync_service/provider/sync_service_provider.dart';
import 'package:flutter_drift_db/features/chat/data/model/chat_message.dart';
import 'package:flutter_drift_db/features/chat/screens/provider/provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String name;
  final String roomId;
  const ChatScreen({super.key, required this.name, required this.roomId});

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  String get roomId => widget.roomId;

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final tempId = '${roomId}_${DateTime.now().millisecondsSinceEpoch}';

    // Notun message object toiri
    final newMessage = ChatMessage(
      tempId: tempId,
      roomId: roomId,
      senderName: widget.name,
      senderId: ref.read(localStorageProvider).getActiveUserId() ?? '',
      content: text,
      createdAt: DateTime.now(),
    );
    ref.read(chatProvider.notifier).sendMessage(newMessage);

    _messageController.clear();
  }

  Future<void> joinRoom() async {
    ref.read(chatProvider.notifier).joinRoom(roomId);
  }

  void syncPendingMessages() {
    print('🔄 Messages sync triggered');
    ref.read(syncServiceProvider).syncPendingMessages();
  }

  @override
  void initState() {
    super.initState();
    joinRoom();
    Future.microtask(() {
      ref.read(chatProvider.notifier).getMessages(roomId: roomId);
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.listen(socketConnectionStatusProvider, (previous, next) {
        next.whenData((isConnected) {
          syncPendingMessages();
        });
      });
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatMessageProviderState = ref.watch(chatMessageProvider(roomId));
    final userId = ref.watch(localStorageProvider).getActiveUserId();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Room'),
        elevation: 1,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              print('🔄 Manual sync triggered');
              ref.read(syncServiceProvider).syncPendingMessages();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: chatMessageProviderState.maybeWhen(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) =>
                  Center(child: Text(error.toString())),
              data: (data) {
                final messages = data.reversed.toList();
                if (messages.isEmpty) {
                  return const Center(child: Text('No messages yet'));
                }
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isMe = message.senderId == userId;
                    print(message.senderId);
                    print(userId);
                    return _buildMessageBubble(message, isMe);
                  },
                );
              },
              orElse: () {
                return const Center(child: Text('Something went wrong'));
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  // Chat Bubble UI
  Widget _buildMessageBubble(ChatMessage message, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (isMe && message.status == MessageStatus.pending)
            Icon(Icons.pending, size: 15, color: Colors.grey.shade600),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            decoration: BoxDecoration(
              color: isMe ? Colors.blueAccent : Colors.grey[300],
              borderRadius: BorderRadius.circular(16).copyWith(
                bottomRight: isMe ? const Radius.circular(0) : null,
                bottomLeft: !isMe ? const Radius.circular(0) : null,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message.content ?? '',
                  style: TextStyle(
                    fontSize: 15,
                    color: isMe ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          if (!isMe && message.status == MessageStatus.pending)
            Icon(Icons.pending, size: 15, color: Colors.grey.shade600),
        ],
      ),
    );
  }

  // Bottom Input Area
  Widget _buildMessageInput() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              backgroundColor: Colors.blueAccent,
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: _sendMessage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
