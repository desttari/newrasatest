import 'package:rasa_app/presentation/profile/controller/profile_impl_provider.dart';
import 'package:rasa_app/presentation/profile/domain/usecases/get_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_user_provider.g.dart';

@riverpod
GetUser getUser(GetUserRef ref) {
  return GetUser(
    profileRepository: ref.watch(profileRepositoryProvider),
  );
}
