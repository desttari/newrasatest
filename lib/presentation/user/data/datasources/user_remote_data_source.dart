import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/user/domain/entities/chat_message_model.dart';

abstract class UserRemoteDataSource {
  Future<Either<String, List<UserModel>>> getAllUserTenagaAhli();
  Stream<List<ChatMessageModel>> getMessages(String chatRoomId);

  Future<Either<String, Unit>> sendMessage({
    required String chatRoomId,
    required String message,
    required String senderId,
  });
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final FirebaseFirestore firestore;

  UserRemoteDataSourceImpl({required this.firestore});

  @override
  Future<Either<String, List<UserModel>>> getAllUserTenagaAhli() async {
    try {
      final snapshot = await firestore
          .collection('users')
          .where('role', isEqualTo: 'tenaga_ahli')
          .get();
      final users =
          snapshot.docs.map((doc) => UserModel.fromJson(doc.data())).toList();
      return Right(users);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Stream<List<ChatMessageModel>> getMessages(String chatRoomId) {
    return firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('created_at', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ChatMessageModel.fromJson(doc.data()))
            .toList());
  }

  @override
  Future<Either<String, Unit>> sendMessage({
    required String chatRoomId,
    required String message,
    required String senderId,
  }) async {
    try {
      final messageData = ChatMessageModel(
        senderId: senderId,
        message: message,
        createdAt: null,
        isRead: false,
      ).toJson()
        ..['created_at'] = FieldValue.serverTimestamp();

      await firestore
          .collection('chat_rooms')
          .doc(chatRoomId)
          .collection('messages')
          .add(messageData);

      // ✅ Tambahkan log di sini
      print('Message sent: $message');

      return right(unit); // unit = nilai kosong dari dartz untuk berhasil
    } on FirebaseException catch (e) {
      print('Failed to send message: ${e.message}');
      return left('Failed to send message: ${e.message}');
    } catch (e) {
      print('Unexpected error: $e');
      return left('Unexpected error: $e');
    }
  }
}
