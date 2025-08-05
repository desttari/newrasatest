import 'package:rasa_app/core/main/controllers/authentication_impl_provider.dart';
import 'package:rasa_app/core/main/domain/usecases/reset_password.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'reset_password_provider.g.dart';

@riverpod
ResetPassword resetPassword(ResetPasswordRef ref) {
  return ResetPassword(
    authenticationRepository: ref.watch(authenticationRepositoryProvider),
  );
}
