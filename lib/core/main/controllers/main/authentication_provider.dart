import 'package:rasa_app/core/main/controllers/check_email_verified/check_email_verified_provider.dart';
import 'package:rasa_app/core/main/controllers/login/login_provider.dart';
import 'package:rasa_app/core/main/controllers/register/register_provider.dart';
import 'package:rasa_app/core/main/controllers/reset_password/reset_password_provider.dart';
import 'package:rasa_app/core/main/controllers/send_email_verification/send_email_verification_provider.dart';
import 'package:rasa_app/core/main/domain/entities/user_register_params.dart';
import 'package:rasa_app/core/main/domain/usecases/check_email_verified.dart';
import 'package:rasa_app/core/main/domain/usecases/login.dart';
import 'package:rasa_app/core/main/domain/usecases/register.dart';
import 'package:rasa_app/core/main/domain/usecases/reset_password.dart';
import 'package:rasa_app/core/main/domain/usecases/send_email_verification.dart';
import 'package:rasa_app/core/providers/token_manager_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'authentication_provider.g.dart';

@Riverpod(keepAlive: true)
class Authentication extends _$Authentication {
  @override
  FutureOr<String?> build() async {
    return null;
  }

  Future<void> login({
    required String email,
    required String password,
    required Function(String message) onError,
    required Function(String message) onSuccess,
  }) async {
    state = AsyncLoading();

    final login = ref.watch(loginProvider);
    final checkEmailVerified = ref.watch(checkEmailVerifiedProvider);

    final result = await login(LoginParams(email: email, password: password));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onError(failure);
      },
      (uid) async {
        final verifiedResult = await checkEmailVerified(null);

        verifiedResult.fold(
          (failure) {
            state = AsyncError(failure, StackTrace.current);
            onError(failure);
          },
          (isVerified) async {
            if (!isVerified) {
              onError('Email belum diverifikasi. Silakan cek inbox atau spam.');
              state = AsyncData(null);
              return;
            }

            // lanjutkan jika sudah verified
            final tokenManager = await ref.read(tokenManagerProvider.future);
            await tokenManager.saveToken(uid);
            onSuccess(uid);
            state = AsyncData(uid);
          },
        );
      },
    );
  }

  Future<void> register({
    required String email,
    required String password,
    required UserRegisterParams params,
    required Function(String message) onError,
    required Function(String message) onSuccess,
  }) async {
    state = AsyncLoading();
    Register register = ref.watch(registerProvider);
    final result = await register(RegisterParams(
      email: email,
      password: password,
      params: params,
    ));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onError(failure);
      },
      (success) async {
        onSuccess(success);
        state = AsyncData(success);
      },
    );
  }

  Future<void> resetPassword({
    required String email,
    required Function(String message) onError,
    required Function(String message) onSuccess,
  }) async {
    state = AsyncLoading();
    ResetPassword resetPassword = ref.watch(resetPasswordProvider);
    final result = await resetPassword(ResetPasswordParams(email: email));
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onError(failure);
      },
      (success) {
        onSuccess(success);
        state = AsyncData(success);
      },
    );
  }

  Future<void> sendEmailVerification({
    required Function(String message) onError,
    required Function(String message) onSuccess,
  }) async {
    state = AsyncLoading();
    SendEmailVerification sendEmailVerification =
        ref.watch(sendEmailVerificationProvider);
    final result = await sendEmailVerification(null);
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onError(failure);
      },
      (success) {
        onSuccess(success);
        state = AsyncData(success);
      },
    );
  }

  Future<void> checkEmailVerified({
    required Function(bool isVerified) onCheck,
  }) async {
    state = AsyncLoading();
    CheckEmailVerified checkEmailVerified =
        ref.watch(checkEmailVerifiedProvider);
    final result = await checkEmailVerified(null);
    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onCheck(false);
      },
      (isVerified) {
        state = AsyncData('Email verification checked');
        onCheck(isVerified);
      },
    );
  }
}
