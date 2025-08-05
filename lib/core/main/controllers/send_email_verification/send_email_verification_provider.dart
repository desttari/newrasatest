import 'package:rasa_app/core/main/controllers/authentication_impl_provider.dart';
import 'package:rasa_app/core/main/domain/usecases/send_email_verification.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'send_email_verification_provider.g.dart';

@riverpod
SendEmailVerification sendEmailVerification(SendEmailVerificationRef ref) {
  return SendEmailVerification(
    authenticationRepository: ref.watch(authenticationRepositoryProvider),
  );
}
