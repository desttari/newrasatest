import 'package:rasa_app/core/providers/firebase_provider.dart';
import 'package:rasa_app/presentation/profile/data/datasources/profile_remote_data_source.dart';
import 'package:rasa_app/presentation/profile/data/repositories/profile_repository_impl.dart';
import 'package:rasa_app/presentation/profile/domain/repository/profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_impl_provider.g.dart';

@riverpod
ProfileRepository profileRepository(ProfileRepositoryRef ref) {
  return ProfileRepositoryImpl(
    remoteDataSource: ProfileRemoteDataSourceImpl(
      firestore: ref.watch(firebaseFirestoreProvider),
    ),
  );
}
