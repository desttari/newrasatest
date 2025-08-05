import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';
import 'package:rasa_app/presentation/user/domain/repository/user_repository.dart';

class SendMessage implements UseCase<Unit, SendMessageParams> {
  final UserRepository repository;

  SendMessage({required this.repository});

  @override
  Future<Either<String, Unit>> call(SendMessageParams params) {
    return repository.sendMessage(
      chatRoomId: params.chatRoomId,
      message: params.message,
      senderId: params.senderId,
    );
  }
}

class SendMessageParams {
  final String chatRoomId;
  final String message;
  final String senderId;

  SendMessageParams({
    required this.chatRoomId,
    required this.message,
    required this.senderId,
  });
}
