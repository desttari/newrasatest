import 'package:rasa_app/presentation/user/controllers/user_impl_provider.dart';
import 'package:rasa_app/presentation/user/domain/usecases/send_message.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'send_message_provider.g.dart';

@riverpod
SendMessage sendMessage(SendMessageRef ref) {
  return SendMessage(
    repository: ref.watch(userRepositoryProvider),
  );
}
