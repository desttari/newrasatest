import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rasa_app/core/main/domain/entities/user_register_params.dart';

abstract class AuthenticationRemoteDataSource {
  Future<Either<String, String>> login({
    required String email,
    required String password,
  });
  Future<Either<String, String>> register({
    required String email,
    required String password,
    required UserRegisterParams params,
  });
  Future<Either<String, String>> resetPassword({
    required String email,
  });
  Future<Either<String, String>> sendEmailVerification();
  Future<Either<String, bool>> checkEmailVerified();
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  final FirebaseAuth firebaseAuth;

  AuthenticationRemoteDataSourceImpl({required this.firebaseAuth});

  @override
  Future<Either<String, String>> login(
      {required String email, required String password}) async {
    try {
      final result = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return Right(result.user?.uid ?? 'Login successful');
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Login failed');
    } catch (e) {
      return Left('Unexpected error: $e');
    }
  }

  @override
  Future<Either<String, String>> register({
    required String email,
    required String password,
    required UserRegisterParams params,
  }) async {
    try {
      final result = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = result.user;
      if (user == null) return Left('User registration failed');

      // ✅ Kirim email verifikasi
      await user.sendEmailVerification();

      final firestore = FirebaseFirestore.instance;

      final userData = params.toJson();
      userData['uid'] = user.uid;
      userData['created_at'] = FieldValue.serverTimestamp();

      await firestore.collection('users').doc(user.uid).set(userData);

      return Right('Registration successful. Please verify your email.');
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Registration failed');
    } catch (e) {
      return Left('Unexpected error: $e');
    }
  }

  @override
  Future<Either<String, String>> resetPassword({required String email}) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
      return Right('Password reset email sent');
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Failed to send password reset email');
    } catch (e) {
      return Left('Unexpected error: $e');
    }
  }

  @override
  Future<Either<String, String>> sendEmailVerification() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return Left("User is not logged in");
      if (user.emailVerified) return Right("Email already verified");

      await user.sendEmailVerification();
      return Right("Verification email sent");
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? 'Failed to send verification email');
    } catch (e) {
      return Left('Unexpected error: $e');
    }
  }

  @override
  Future<Either<String, bool>> checkEmailVerified() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return Left("User is not logged in");

      await user.reload(); // important!
      final updatedUser = firebaseAuth.currentUser;
      return Right(updatedUser?.emailVerified ?? false);
    } catch (e) {
      return Left('Failed to check verification status: $e');
    }
  }
}
