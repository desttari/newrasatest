import 'package:rasa_app/core/providers/firebase_provider.dart';
import 'package:rasa_app/presentation/konsulen/data/datasources/konsulen_remote_data_source.dart';
import 'package:rasa_app/presentation/konsulen/data/repositories/konsulen_repository_impl.dart';
import 'package:rasa_app/presentation/konsulen/domain/repository/konsulen_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'konsulen_impl_provider.g.dart';

@riverpod
KonsulenRepository konsulenRepository(KonsulenRepositoryRef ref) {
  return KonsulenRepositoryImpl(
    remoteDataSource: KonsulenRemoteDataSourceImpl(
      firestore: ref.watch(firebaseFirestoreProvider),
    ),
  );
}
