import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';

class CheckEmailVerified implements UseCase<bool, void> {
  final AuthenticationRepository authenticationRepository;

  CheckEmailVerified({required this.authenticationRepository});

  @override
  Future<Either<String, bool>> call(void params) {
    return authenticationRepository.checkEmailVerified();
  }
}
