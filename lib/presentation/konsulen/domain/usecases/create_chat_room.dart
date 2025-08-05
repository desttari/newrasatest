import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';
import 'package:rasa_app/presentation/konsulen/domain/repository/konsulen_repository.dart';

class CreateChatRoom implements UseCase<void, CreateChatRoomParams> {
  final KonsulenRepository repository;

  CreateChatRoom({required this.repository});

  @override
  Future<Either<String, void>> call(CreateChatRoomParams params) async {
    return await repository.createChatRoomIfNotExists(
      currentUserId: params.currentUserId,
      peerUserId: params.peerUserId,
    );
  }
}

class CreateChatRoomParams {
  final String currentUserId;
  final String peerUserId;

  CreateChatRoomParams({
    required this.currentUserId,
    required this.peerUserId,
  });
}
