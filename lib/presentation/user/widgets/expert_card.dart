import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rasa_app/core/helpers/generate_chat_room/generate_chat_room.dart';
import 'package:rasa_app/core/routers/router_name.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/konsulen/controllers/create_chat_room/post_create_chat_room_provider.dart';

class ExpertCard extends ConsumerWidget {
  final UserModel data;
  final String currentUserId;

  const ExpertCard({
    super.key,
    required this.data,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white, size: 28),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.fullName ?? '-',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    'Tenaga Ahli',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Schedule
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16),
              const SizedBox(width: 6),
              Text(data.tanggalPraktek ?? '-'),
              const SizedBox(width: 16),
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 6),
              Text(data.jamPraktek ?? '-'),
            ],
          ),
          const SizedBox(height: 16),

          // Chat Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final result =
                    await ref.read(postCreateChatRoomProvider.notifier).create(
                          currentUserId: currentUserId,
                          peerUserId: data.uid ?? '',
                        );

                result.fold(
                  (error) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Gagal mulai chat: $error')),
                    );
                  },
                  (_) {
                    final chatRoomId =
                        generateChatRoomId(currentUserId, data.uid ?? '');
                    context.pushNamed(
                      RouteName.chatRoomKonsulen,
                      extra: {
                        'chatRoomId': chatRoomId,
                        'name': data.fullName,
                      },
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDDE6E1),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text("Chat"),
            ),
          )
        ],
      ),
    );
  }
}
