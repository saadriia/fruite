import 'package:dartz/dartz.dart';
import 'package:fruithub/core/errors/Failures.dart';
import 'package:fruithub/core/errors/exeption.dart';
import 'package:fruithub/core/services/databaseservice.dart';
import 'package:fruithub/core/services/supabase_auth_services.dart';
import 'package:fruithub/core/utils/backend_endpoint.dart';
import 'package:fruithub/features/auth/Data/models/user_model.dart';
import 'package:fruithub/features/auth/domain/auth_repo.dart';
import 'package:fruithub/features/auth/domain/entities/user_entity.dart';
import 'dart:developer';

class AuthRepoImpl extends AuthRepo {
  final SupabaseAuthServices supabaseAuthServices;
  final DatabaseService databaseService;

  AuthRepoImpl({
    required this.supabaseAuthServices,
    required this.databaseService,
  });

  @override
  Future<Either<Failure, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    try {
      var user = await supabaseAuthServices.createUserWithEmailAndPassword(
        email: email,
        password: password,
        name: name,
      );
      var userEntity = UserModel.fromSupabaseUser(user);
      await addUserData(user: userEntity);
      return Right(userEntity);
    } on CustomException catch (e) {
      return Left((ServerFailure(e.message)));
    } catch (e) {
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      var user = await supabaseAuthServices.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = UserModel.fromSupabaseUser(user);
      return Right(userEntity);
    } on CustomException catch (e) {
      return Left((ServerFailure(e.message)));
    } catch (e) {
      log(
        "Exception in AuthRepoImpl.signInWithEmailAndPassword: ${e.toString()}",
      );
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGoogle() async {
    try {
      await supabaseAuthServices.signInWithGoogle();
      final user = supabaseAuthServices.currentUser;
      if (user == null) {
        return Left(ServerFailure('جاري التوجيه لتسجيل الدخول...'));
      }

      var userEntity = UserModel.fromSupabaseUser(user);
      var isUserExists = await databaseService.checkIfDataExists(
        path: BackendEndpoint.addUserData,
        docId: user.id,
      );

      if (isUserExists) {
        final existing = await databaseService.getData(
          path: BackendEndpoint.addUserData,
          documentId: user.id,
        );
        return Right(UserModel.fromMap(Map<String, dynamic>.from(existing)));
      } else {
        await addUserData(user: userEntity);
        return Right(userEntity);
      }
    } on CustomException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      log("Exception in AuthRepoImpl.signInWithGoogle: ${e.toString()}");
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithFacebook() async {
    try {
      await supabaseAuthServices.signInWithFacebook();
      final user = supabaseAuthServices.currentUser;
      if (user == null) {
        return Left(ServerFailure('جاري التوجيه لتسجيل الدخول...'));
      }

      var userEntity = UserModel.fromSupabaseUser(user);
      var isUserExists = await databaseService.checkIfDataExists(
        path: BackendEndpoint.addUserData,
        docId: user.id,
      );

      if (isUserExists) {
        final existing = await databaseService.getData(
          path: BackendEndpoint.addUserData,
          documentId: user.id,
        );
        return Right(UserModel.fromMap(Map<String, dynamic>.from(existing)));
      } else {
        await addUserData(user: userEntity);
        return Right(userEntity);
      }
    } on CustomException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      log("Exception in AuthRepoImpl.signInWithFacebook: ${e.toString()}");
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> signInWithGithub() async {
    try {
      await supabaseAuthServices.signInWithGithub();
      final user = supabaseAuthServices.currentUser;
      if (user == null) {
        return Left(ServerFailure('جاري التوجيه لتسجيل الدخول...'));
      }

      var userEntity = UserModel.fromSupabaseUser(user);
      var isUserExists = await databaseService.checkIfDataExists(
        path: BackendEndpoint.addUserData,
        docId: user.id,
      );

      if (isUserExists) {
        final existing = await databaseService.getData(
          path: BackendEndpoint.addUserData,
          documentId: user.id,
        );
        return Right(UserModel.fromMap(Map<String, dynamic>.from(existing)));
      } else {
        await addUserData(user: userEntity);
        return Right(userEntity);
      }
    } on CustomException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      log("Exception in AuthRepoImpl.signInWithGithub: ${e.toString()}");
      return Left(ServerFailure('حدث خطأ غير متوقع'));
    }
  }

  @override
  Future addUserData({required UserEntity user}) async {
    await databaseService.addData(
      path: BackendEndpoint.addUserData,
      data: user.toMap(),
      documentId: user.uId,
    );
  }
}
