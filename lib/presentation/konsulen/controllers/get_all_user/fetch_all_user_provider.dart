import 'package:rasa_app/presentation/konsulen/controllers/get_all_user/get_all_user_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/get_all_user.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fetch_all_user_provider.g.dart';

@riverpod
class FetchAllUser extends _$FetchAllUser {
  @override
  FutureOr<List<UserModel>?> build() async {
    state = const AsyncLoading();
    GetAllUser getAllUser = ref.watch(getAllUserProvider);
    final result = await getAllUser.call(null);
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return null;
      },
      (userList) {
        state = AsyncData(userList);
        return userList;
      },
    );
  }
}
