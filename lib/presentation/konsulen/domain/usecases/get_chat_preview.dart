import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';
import 'package:rasa_app/presentation/konsulen/domain/entities/chat_preview_model.dart';
import 'package:rasa_app/presentation/konsulen/domain/repository/konsulen_repository.dart';

class GetChatPreview implements UseCase<List<ChatPreviewModel>, void> {
  final KonsulenRepository repository;

  GetChatPreview({required this.repository});

  @override
  Future<Either<String, List<ChatPreviewModel>>> call(void params) async {
    return await repository.getChatPreview();
  }
}