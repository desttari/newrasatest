import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/konsulen/domain/entities/chat_preview_model.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';

abstract class KonsulenRepository {
  Future<Either<String, List<UserModel>>> getAllUser();
  Future<Either<String, List<ChatPreviewModel>>> getChatPreview();
  Future<Either<String, void>> createChatRoomIfNotExists({
    required String currentUserId,
    required String peerUserId,
  });
}
