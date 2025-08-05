import 'package:dartz/dartz.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rasa_app/presentation/user/domain/usecases/send_message.dart';
import 'send_message_provider.dart';

part 'post_send_message_provider.g.dart';

@Riverpod(keepAlive: true)
class PostSendMessage extends _$PostSendMessage {
  @override
  FutureOr<Unit?> build() {
    // default state awal = null (belum kirim)
    return null;
  }

  Future<void> send({
    required String chatRoomId,
    required String message,
    required String senderId,
  }) async {
    state = const AsyncLoading();

    final result = await ref.read(sendMessageProvider).call(
          SendMessageParams(
            chatRoomId: chatRoomId,
            message: message,
            senderId: senderId,
          ),
        );
    result.fold(
      (error) => state = AsyncError(error, StackTrace.current),
      (_) => state = const AsyncData(null),
    );
  }
}
