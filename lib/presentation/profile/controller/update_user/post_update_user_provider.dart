import 'package:rasa_app/presentation/profile/controller/update_user/update_user_provider.dart';
import 'package:rasa_app/presentation/profile/domain/entities/update_user_params.dart';
import 'package:rasa_app/presentation/profile/domain/usecases/update_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'post_update_user_provider.g.dart';

@Riverpod(keepAlive: true)
class PostUpdateUser extends _$PostUpdateUser {
  @override
  FutureOr<String?> build() {
    return null;
  }

  Future<void> postUpdateUser({
    required String uid,
    required UpdateUserParams user,
    required Function(String message) onError,
    required Function(String message) onSuccess,
  }) async {
    state = AsyncLoading();
    UpdateUser updateUser = ref.watch(updateUserProvider);
    final result = await updateUser(UpdateUserParamss(uid: uid, user: user));

    result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        onError(failure);
      },
      (successMessage) {
        state = AsyncData(successMessage);
        onSuccess(successMessage);
      },
    );
  }
}
