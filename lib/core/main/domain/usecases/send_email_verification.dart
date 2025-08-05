import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';

class SendEmailVerification implements UseCase<String, void> {
  final AuthenticationRepository authenticationRepository;

  SendEmailVerification({required this.authenticationRepository});

  @override
  Future<Either<String, String>> call(void params) {
    return authenticationRepository.sendEmailVerification();
  }
}
