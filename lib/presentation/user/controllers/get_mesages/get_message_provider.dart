import 'package:rasa_app/presentation/user/controllers/user_impl_provider.dart';
import 'package:rasa_app/presentation/user/domain/usecases/get_messages.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_message_provider.g.dart';

@riverpod
GetMessages getMessages(GetMessagesRef ref) {
  return GetMessages(
    repository: ref.watch(userRepositoryProvider),
  );
}
