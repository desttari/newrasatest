import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/user/domain/entities/chat_message_model.dart';

abstract class UserRepository {
  Future<Either<String, List<UserModel>>> getAllUserTenagaAhli();
  Stream<List<ChatMessageModel>> getMessages(String chatRoomId);
  Future<Either<String, Unit>> sendMessage({
    required String chatRoomId,
    required String message,
    required String senderId,
  });
}
