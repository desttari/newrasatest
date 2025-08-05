import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rasa_app/core/helpers/time/format_time.dart';
import 'package:rasa_app/presentation/user/controllers/get_mesages/fetch_message_provider.dart';
import 'package:rasa_app/presentation/user/controllers/send_message/post_send_message_provider.dart';

class ChatRoomKonsulenPage extends HookConsumerWidget {
  final String? name;
  final String chatRoomId;

  const ChatRoomKonsulenPage({
    super.key,
    this.name,
    required this.chatRoomId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    final messagesAsync = ref.watch(fetchMessageProvider(chatRoomId));
    final messageController = useTextEditingController();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F1),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.home, size: 28),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        name ?? "-",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Chat area
            Expanded(
              child: messagesAsync.when(
                data: (messages) => ListView.builder(
                  reverse: true,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    return ChatBubble(
                      message: msg.message ?? '',
                      isMe: msg.senderId == uid,
                      time: formatTime(msg.createdAt),
                    );
                  },
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
              ),
            ),

            // Input area
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.05), blurRadius: 4),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: "Ketik Di Sini",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      final message = messageController.text.trim();
                      if (message.isEmpty || uid == null) return;

                      print(
                          'Sending message: $message from user $uid to room $chatRoomId');

                      await ref.read(postSendMessageProvider.notifier).send(
                            chatRoomId: chatRoomId,
                            message: message,
                            senderId: uid,
                          );

                      messageController.clear();
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final String? time;
  final bool isIcon;

  const ChatBubble({
    super.key,
    required this.message,
    required this.isMe,
    this.time,
    this.isIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final bubbleColor =
        isMe ? const Color(0xFF295D53) : const Color(0xFFFDF1DC);
    final textColor = isMe ? Colors.white : Colors.black87;

    return Column(
      crossAxisAlignment:
          isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Container(
          padding: isIcon
              ? const EdgeInsets.all(8)
              : const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          margin: const EdgeInsets.symmetric(vertical: 4),
          constraints: const BoxConstraints(maxWidth: 280),
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message,
            style: TextStyle(color: textColor),
          ),
        ),
        if (time != null)
          Padding(
            padding: const EdgeInsets.only(top: 2.0, bottom: 6.0),
            child: Text(
              time!,
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          ),
      ],
    );
  }
}
