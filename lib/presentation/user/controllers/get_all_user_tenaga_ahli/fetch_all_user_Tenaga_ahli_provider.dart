import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/user/controllers/get_all_user_tenaga_ahli/get_all_user_tenaga_ahli_provider.dart';
import 'package:rasa_app/presentation/user/domain/usecases/get_all_user_tenaga_ahli.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fetch_all_user_Tenaga_ahli_provider.g.dart';

@riverpod
class FetchAllUserTenagaAhli extends _$FetchAllUserTenagaAhli {
  @override
  FutureOr<List<UserModel>?> build() async {
    GetAllUserTenagaAhli getAllUserTenagaAhli =
        ref.watch(getAllUserTenagaAhliProvider);
    final result = await getAllUserTenagaAhli.call(null);
    return result.fold(
      (error) {
        state = AsyncError(error, StackTrace.current);
        return null;
      },
      (userList) {
        state = AsyncData(userList);
        return userList;
      },
    );
  }
}
