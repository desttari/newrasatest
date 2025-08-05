import 'package:rasa_app/core/main/controllers/authentication_impl_provider.dart';
import 'package:rasa_app/core/main/domain/usecases/check_email_verified.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'check_email_verified_provider.g.dart';

@riverpod
CheckEmailVerified checkEmailVerified(CheckEmailVerifiedRef ref) {
  return CheckEmailVerified(
    authenticationRepository: ref.watch(authenticationRepositoryProvider),
  );
}
