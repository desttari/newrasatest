import 'package:rasa_app/core/main/controllers/authentication_impl_provider.dart';
import 'package:rasa_app/core/main/domain/usecases/register.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_provider.g.dart';

@riverpod
Register register(RegisterRef ref) {
  return Register(
    authenticationRepository: ref.watch(authenticationRepositoryProvider),
  );
}
