import 'package:rasa_app/presentation/konsulen/controllers/konsulen_impl_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/create_chat_room.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'create_chat_room_provider.g.dart';

@riverpod
CreateChatRoom createChatRoom (CreateChatRoomRef ref) {
  return CreateChatRoom(
    repository: ref.watch(konsulenRepositoryProvider),
  );
}