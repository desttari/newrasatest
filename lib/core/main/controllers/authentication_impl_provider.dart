import 'package:rasa_app/core/main/data/datasources/authentication_remote_data_source.dart';
import 'package:rasa_app/core/main/data/repositories/authentication_repository_impl.dart';
import 'package:rasa_app/core/main/domain/repository/authentication_repository.dart';
import 'package:rasa_app/core/providers/firebase_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'authentication_impl_provider.g.dart';

@riverpod
AuthenticationRepository authenticationRepository(
    AuthenticationRepositoryRef ref) {
  return AuthenticationRepositoryImpl(
    remoteDataSource: AuthenticationRemoteDataSourceImpl(
      firebaseAuth: ref.watch(firebaseAuthProvider),
    ),
  );
}
