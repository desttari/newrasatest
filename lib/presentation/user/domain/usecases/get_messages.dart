import 'package:rasa_app/presentation/user/domain/entities/chat_message_model.dart';
import 'package:rasa_app/presentation/user/domain/repository/user_repository.dart';

class GetMessages {
  final UserRepository repository;

  GetMessages({required this.repository});

  Stream<List<ChatMessageModel>> call(String chatRoomId) {
    return repository.getMessages(chatRoomId);
  }
}
