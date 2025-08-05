import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';

class ResetPassword implements UseCase<String, ResetPasswordParams> {
  final AuthenticationRepository authenticationRepository;

  ResetPassword({required this.authenticationRepository});

  @override
  Future<Either<String, String>> call(ResetPasswordParams params) {
    return authenticationRepository.resetPassword(email: params.email);
  }
}

class ResetPasswordParams {
  final String email;

  ResetPasswordParams({required this.email});
}
