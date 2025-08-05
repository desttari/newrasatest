import 'package:rasa_app/presentation/konsulen/controllers/get_chat_preview/get_chat_preview_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/entities/chat_preview_model.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/get_chat_preview.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fetch_chat_preview_provider.g.dart';

@riverpod
class FetchChatPreview extends _$FetchChatPreview {
  @override
  FutureOr<List<ChatPreviewModel>?> build() async {
    state = AsyncLoading();
    GetChatPreview getChatPreview = ref.watch(getChatPreviewProvider);
    final result = await getChatPreview.call(null);

    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return null;
      },
      (chatPreviews) {
        state = AsyncData(chatPreviews);
        return chatPreviews;
      },
    );
  }
}
