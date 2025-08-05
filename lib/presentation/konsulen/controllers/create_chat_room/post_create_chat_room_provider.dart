import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/konsulen/controllers/create_chat_room/create_chat_room_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/create_chat_room.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_create_chat_room_provider.g.dart';

@Riverpod(keepAlive: true)
class PostCreateChatRoom extends _$PostCreateChatRoom {
  @override
  FutureOr<void> build() {
    // Tidak perlu langsung dipanggil saat build
  }

  Future<Either<String, void>> create({
    required String currentUserId,
    required String peerUserId,
  }) async {
    state = const AsyncLoading();

    final result = await ref.read(createChatRoomProvider).call(
          CreateChatRoomParams(
            currentUserId: currentUserId,
            peerUserId: peerUserId,
          ),
        );

    result.fold(
      (error) => state = AsyncError(error, StackTrace.current),
      (_) => state = const AsyncData(null),
    );

    return result;
  }
}
