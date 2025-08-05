import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/main/data/datasources/authentication_remote_data_source.dart';
import 'package:rasa_app/core/main/domain/entities/user_register_params.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationRemoteDataSource remoteDataSource;

  AuthenticationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, String>> login(
      {required String email, required String password}) async {
    try {
      final result =
          await remoteDataSource.login(email: email, password: password);
      return result.fold(
        (failure) => Left(failure),
        (success) => Right(success),
      );
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  @override
  Future<Either<String, String>> register({
    required String email,
    required String password,
    required UserRegisterParams params,
  }) async {
    try {
      final result = await remoteDataSource.register(
          email: email, password: password, params: params);
      return result.fold(
        (failure) => Left(failure),
        (success) => Right(success),
      );
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  @override
  Future<Either<String, String>> resetPassword({required String email}) async {
    try {
      final result = await remoteDataSource.resetPassword(email: email);
      return result.fold(
        (failure) => Left(failure),
        (success) => Right(success),
      );
    } catch (e) {
      return Left('An unexpected error occurred: $e');
    }
  }

  @override
  Future<Either<String, String>> sendEmailVerification() {
    return remoteDataSource.sendEmailVerification();
  }

  @override
  Future<Either<String, bool>> checkEmailVerified() {
    return remoteDataSource.checkEmailVerified();
  }
}
