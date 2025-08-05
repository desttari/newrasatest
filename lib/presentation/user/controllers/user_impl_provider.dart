import 'package:rasa_app/core/providers/firebase_provider.dart';
import 'package:rasa_app/presentation/user/data/datasources/user_remote_data_source.dart';
import 'package:rasa_app/presentation/user/data/repositories/user_repository_impl.dart';
import 'package:rasa_app/presentation/user/domain/repository/user_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'user_impl_provider.g.dart';

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  return UserRepositoryImpl(
    remoteDataSource: UserRemoteDataSourceImpl(
        firestore: ref.watch(firebaseFirestoreProvider)),
  );
}
