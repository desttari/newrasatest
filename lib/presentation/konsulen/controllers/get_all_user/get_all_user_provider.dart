import 'package:rasa_app/presentation/konsulen/controllers/konsulen_impl_provider.dart';
import 'package:rasa_app/presentation/konsulen/domain/usecases/get_all_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'get_all_user_provider.g.dart';

@riverpod
GetAllUser getAllUser(GetAllUserRef ref) {
  return GetAllUser(
    repository: ref.watch(konsulenRepositoryProvider),
  );
}
