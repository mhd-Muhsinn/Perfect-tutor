part of 'auth_bloc.dart';

sealed class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

final class AuthInitial extends AuthState {}

class Authenticated extends AuthState {
  final User user;
  final TrainerInfoModel? info;
  Authenticated({
    this.info,
    required this.user,
  });
}

class SignedIn extends AuthState {}

class AuthLoading extends AuthState {}

class UnAuthenticated extends AuthState {}

class AuthenticatedErrors extends AuthState {
  final String message;
  AuthenticatedErrors({required this.message});
}

class TrainerCreationLoading extends AuthState {}

class TrainerCreatedSuccess extends AuthState {}

class TrainerCreationFailure extends AuthState {
  final String message;

  TrainerCreationFailure(this.message);
}

class ForgotPasswordLoading extends AuthState {}

class ForgotPasswordSuccess extends AuthState {}

class ForgotPasswordFailure extends AuthState {
  final String message;
  const ForgotPasswordFailure({required this.message});
}
