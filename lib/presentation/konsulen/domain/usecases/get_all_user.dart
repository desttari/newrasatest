import 'package:dartz/dartz.dart';
import 'package:rasa_app/core/utils/usecase/usecase.dart';
import 'package:rasa_app/presentation/konsulen/domain/repository/konsulen_repository.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';

class GetAllUser implements UseCase<List<UserModel>, void> {
  final KonsulenRepository repository;

  GetAllUser({required this.repository});

  @override
  Future<Either<String, List<UserModel>>> call(void params) {
    return repository.getAllUser();
  }
}
