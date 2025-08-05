import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/entities/user_register_params.dart';

abstract class AuthenticationRepository {
  Future<Either<String, String>> login({
    required String email,
    required String password,
  });

  Future<Either<String, String>> register({
    required String email,
    required String password,
    required UserRegisterParams params,
  });
  Future<Either<String, String>> sendEmailVerification();
  Future<Either<String, bool>> checkEmailVerified();
  Future<Either<String, String>> resetPassword({
    required String email,
  });
}
