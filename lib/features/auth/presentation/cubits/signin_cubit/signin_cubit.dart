import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fruithub/features/auth/domain/auth_repo.dart';
import 'package:fruithub/features/auth/domain/entities/user_entity.dart';

part 'signin_state.dart';

class SigninCubit extends Cubit<SigninState> {
  SigninCubit(this.authRepo) : super(SigninInitial());
  final AuthRepo authRepo;

  Future<void> signin(String email, String password) async {
    emit(SigninLoading());
    var result = await authRepo.signInWithEmailAndPassword(email, password);
    result.fold(
      (failure) => emit(SigninFailure(failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(SigninLoading());
    var result = await authRepo.signInWithGoogle();
    result.fold(
      (failure) => emit(SigninFailure(failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity)),
    );
  }

  Future<void> signInWithFacebook() async {
    emit(SigninLoading());
    var result = await authRepo.signInWithFacebook();
    result.fold(
      (failure) => emit(SigninFailure(failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity)),
    );
  }

  Future<void> signInWithGithub() async {
    emit(SigninLoading());
    var result = await authRepo.signInWithGithub();
    result.fold(
      (failure) => emit(SigninFailure(failure.message)),
      (userEntity) => emit(SigninSuccess(userEntity)),
    );
  }
}
