


part of 'signin_cubit.dart';
 


sealed class SigninState extends Equatable {
  const SigninState();

  @override
  List<Object> get props => [];
}

final class SigninInitial extends SigninState {}

final class SigninLoading extends SigninState {}
final class SigninSuccess extends SigninState {
  final UserEntity userEntity;

  const SigninSuccess(  this.userEntity);

  @override
  List<Object> get props => [userEntity];
}
final class SigninFailure extends SigninState {
  final String message;

  const SigninFailure(this.message);

  @override
  List<Object> get props => [message];
}
