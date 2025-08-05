import 'package:rasa_app/presentation/profile/controller/get_user/get_user_provider.dart';
import 'package:rasa_app/presentation/profile/domain/entities/user_model.dart';
import 'package:rasa_app/presentation/profile/domain/usecases/get_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fetch_user_provider.g.dart';

@riverpod
class FetchUser extends _$FetchUser {
  @override
  FutureOr<UserModel?> build(String uid) async {
    state = const AsyncLoading();
    GetUser getUser = ref.watch(getUserProvider);
    final result = await getUser(uid);
    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return null;
      },
      (user) {
        state = AsyncData(user);
        return user;
      },
    );
  }
}
