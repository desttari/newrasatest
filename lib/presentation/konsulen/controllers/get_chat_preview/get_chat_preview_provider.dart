import 'package:rasa_app/presentation/konsulen/controllers/konsulen_impl_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/get_chat_preview.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_chat_preview_provider.g.dart';

@riverpod
GetChatPreview getChatPreview (GetChatPreviewRef ref) {
  return GetChatPreview(
    repository: ref.watch(konsulenRepositoryProvider),
  );
}