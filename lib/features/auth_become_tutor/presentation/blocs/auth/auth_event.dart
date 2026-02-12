part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

class CheckLoginStatusEvent extends AuthEvent {}

class SignInEvent extends AuthEvent {

  final String email;
  final String password;
  SignInEvent( {required this.email, required this.password});
}

class SignUpEvent extends AuthEvent {
  final TrainerModel user;
  SignUpEvent({required this.user});
}

class LogOutEvent extends AuthEvent {}

class CreateTrainerEvent extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String phoneNumber;
  final String courseCategory;
  final double salary;

  CreateTrainerEvent({
    required this.email,
    required this.password,
    required this.name,
    required this.phoneNumber,
    required this.courseCategory,
    required this.salary,
  });
}

//ForgotPassword
class ForgotPasswordEvent extends AuthEvent {
  final String email;
  const ForgotPasswordEvent({required this.email});
}

