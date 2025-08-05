import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/user/data/datasources/user_remote_data_source.dart';
import 'package:rasa_app/presentation/user/domain/entities/chat_message_model.dart';
import 'package:rasa_app/presentation/user/domain/repository/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, List<UserModel>>> getAllUserTenagaAhli() async {
    try {
      final result = await remoteDataSource.getAllUserTenagaAhli();
      return result.fold(
        (error) => Left(error),
        (userList) => Right(userList),
      );
    } catch (e) {
      return Left('Failed to fetch tenaga ahli users: $e');
    }
  }

  @override
  Stream<List<ChatMessageModel>> getMessages(String chatRoomId) {
    return remoteDataSource.getMessages(chatRoomId);
  }

  @override
  Future<Either<String, Unit>> sendMessage({
    required String chatRoomId,
    required String message,
    required String senderId,
  }) {
    return remoteDataSource.sendMessage(
      chatRoomId: chatRoomId,
      message: message,
      senderId: senderId,
    );
  }
}
