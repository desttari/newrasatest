import 'package:rasa_app/presentation/user/controllers/user_impl_provider.dart';
import 'package:rasa_app/presentation/user/domain/usecases/get_all_user_tenaga_ahli.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_all_user_tenaga_ahli_provider.g.dart';

@riverpod
GetAllUserTenagaAhli getAllUserTenagaAhli (GetAllUserTenagaAhliRef ref) {
  return GetAllUserTenagaAhli(
    repository: ref.watch(userRepositoryProvider),
  );
}