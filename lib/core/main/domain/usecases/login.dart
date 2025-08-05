import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';

class Login implements UseCase<String, LoginParams> {
  final AuthenticationRepository authenticationRepository;

  Login({required this.authenticationRepository});

  @override
  Future<Either<String, String>> call(LoginParams params) {
    return authenticationRepository.login(
      email: params.email,
      password: params.password,
    );
  }

  
}

class LoginParams {
  final String email;
  final String password;

  LoginParams({
    required this.email,
    required this.password,
  });
}
