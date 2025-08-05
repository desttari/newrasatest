import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/user/domain/repository/user_repository.dart';

class GetAllUserTenagaAhli implements UseCase<List<UserModel>, void> {
  final UserRepository repository;

  GetAllUserTenagaAhli({required this.repository});

  @override
  Future<Either<String, List<UserModel>>> call(void params) async {
    return await repository.getAllUserTenagaAhli();
  }
}