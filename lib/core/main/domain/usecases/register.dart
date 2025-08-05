import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/domain/entities/user_register_params.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';

class Register implements UseCase<String, RegisterParams> {
  final AuthenticationRepository authenticationRepository;

  Register({required this.authenticationRepository});

  @override
  Future<Either<String, String>> call(RegisterParams params) {
    return authenticationRepository.register(
      email: params.email,
      password: params.password,
      params: params.params,
    );
  }
}

class RegisterParams {
  final String email;
  final String password;
  final UserRegisterParams params;

  RegisterParams({
    required this.email,
    required this.password,
    required this.params,
  });
}