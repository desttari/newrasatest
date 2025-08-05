import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:rasa_app/presentation/konsulen/domain/entities/chat_preview_model.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';

abstract class KonsulenRemoteDataSource {
  Future<Either<String, List<UserModel>>> getAllUser();
  Future<Either<String, List<ChatPreviewModel>>> getChatPreview();
  Future<Either<String, void>> createChatRoomIfNotExists({
    required String currentUserId,
    required String peerUserId,
  });
}

class KonsulenRemoteDataSourceImpl implements KonsulenRemoteDataSource {
  final FirebaseFirestore firestore;

  KonsulenRemoteDataSourceImpl({required this.firestore});

  @override
  Future<Either<String, List<UserModel>>> getAllUser() async {
    try {
      final snapshot = await firestore
          .collection('users')
          .where('role', isNotEqualTo: 'tenaga_ahli')
          .get();
      final List<UserModel> userList =
          snapshot.docs.map((doc) => UserModel.fromJson(doc.data())).toList();
      return Right(userList);
    } catch (e) {
      return Left('Failed to fetch users: $e');
    }
  }

  @override
  Future<Either<String, List<ChatPreviewModel>>> getChatPreview() async {
    try {
      final snapshot = await firestore
          .collection('chat_previews')
          .orderBy('last_message_time', descending: true)
          .get();
      final List<ChatPreviewModel> chatPreviews = snapshot.docs
          .map((doc) => ChatPreviewModel.fromJson(doc.data()))
          .toList();
      return Right(chatPreviews);
    } catch (e) {
      return Left('Failed to fetch chat previews: $e');
    }
  }

  @override
  Future<Either<String, void>> createChatRoomIfNotExists(
      {required String currentUserId, required String peerUserId}) async {
    try {
      // Buat ID unik yang sama untuk dua user
      final chatRoomId = currentUserId.compareTo(peerUserId) < 0
          ? '${currentUserId}_$peerUserId'
          : '${peerUserId}_$currentUserId';

      final doc = firestore.collection('chat_rooms').doc(chatRoomId);

      final snapshot = await doc.get();

      if (!snapshot.exists) {
        await doc.set({
          'participants': [currentUserId, peerUserId],
          'last_message': null,
          'last_message_time': FieldValue.serverTimestamp(),
          'last_sender_id': null,
          'unread_count_$peerUserId': 0,
          'unread_count_$currentUserId': 0,
          'created_at': FieldValue.serverTimestamp(),
        });
      }

      return right(null);
    } catch (e) {
      return left('Failed to create chat room: $e');
    }
  }
}
