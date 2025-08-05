import 'package:rasa_app/presentation/user/controllers/get_mesages/get_message_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rasa_app/presentation/user/domain/entities/chat_message_model.dart';
import 'package:rasa_app/presentation/user/domain/usecases/get_messages.dart';

part 'fetch_message_provider.g.dart';

@riverpod
Stream<List<ChatMessageModel>> fetchMessage(
    FetchMessageRef ref, String chatRoomId) {
  final getMessages = ref.watch(getMessagesProvider);
  return getMessages(chatRoomId);
}
