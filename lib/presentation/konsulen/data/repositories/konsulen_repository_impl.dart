import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/konsulen/data/datasources/konsulen_remote_data_source.dart';
import 'package:rasa_app/presentation/konsulen/domain/entities/chat_preview_model.dart';
import 'package:rasa_app/presentation/konsulen/domain/repository/konsulen_repository.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';

class KonsulenRepositoryImpl implements KonsulenRepository {
  final KonsulenRemoteDataSource remoteDataSource;

  KonsulenRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, List<UserModel>>> getAllUser() async {
    try {
      final result = await remoteDataSource.getAllUser();
      return result.fold(
        (error) => Left(error),
        (userList) => Right(userList),
      );
    } catch (e) {
      return Left('Failed to fetch users: $e');
    }
  }

  @override
  Future<Either<String, List<ChatPreviewModel>>> getChatPreview() async {
    try {
      final result = await remoteDataSource.getChatPreview();
      return result.fold(
        (error) => Left(error),
        (chatPreviews) => Right(chatPreviews),
      );
    } catch (e) {
      return Left('Failed to fetch chat previews: $e');
    }
  }

  @override
  Future<Either<String, void>> createChatRoomIfNotExists(
      {required String currentUserId, required String peerUserId}) async {
    try {
      final result = await remoteDataSource.createChatRoomIfNotExists(
        currentUserId: currentUserId,
        peerUserId: peerUserId,
      );
      return result.fold(
        (error) => Left(error),
        (_) => const Right(null),
      );
    } catch (e) {
      return Left('Failed to create chat room: $e');
    }
  }
}
