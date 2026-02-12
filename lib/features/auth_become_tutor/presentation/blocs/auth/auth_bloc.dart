import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:perfect_admin/data/models/trainer_info_model.dart';
import 'package:perfect_admin/data/models/trainer_model.dart';
import 'package:perfect_admin/features/auth_become_tutor/data/repositories/auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _authRepository = AuthRepository();
  AuthBloc() : super(AuthInitial()) {
    on<CheckLoginStatusEvent>(_checkLoginStatus);
    on<SignInEvent>(_signIn);
    on<LogOutEvent>(_signOut);
    on<SignUpEvent>(_signUp);
    on<ForgotPasswordEvent>(_forgotPassword);
  }

  Future<void> _forgotPassword(
      ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(ForgotPasswordLoading());
    try {
      await _authRepository.forgotPasswordemail(event.email);
      emit(ForgotPasswordSuccess());
    } catch (e) {
      emit(ForgotPasswordFailure(message: e.toString()));
    }
  }

  Future<void> _signOut(LogOutEvent event, Emitter<AuthState> emit) async {
    try {
      await _authRepository.signout();
      emit(UnAuthenticated());
    } catch (e) {
      emit(AuthenticatedErrors(message: e.toString()));
    }
  }

  Future<void> _signIn(SignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user =
          await _authRepository.signInWithEmail(event.email, event.password);
      if (user != null) {
        final trainer = await _authRepository.getdetails(user.uid);
        emit(Authenticated(user: user, info: trainer));
        return;
      } else {
        emit(AuthenticatedErrors(message: "User not found"));
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        emit(AuthenticatedErrors(message: 'No user found with this email'));
      } else if (e.code == 'wrong-password') {
        emit(AuthenticatedErrors(message: 'Incorrect password'));
      } else if (e.code == 'unauthorized') {
        emit(AuthenticatedErrors(message: 'Access denied: Not an admin'));
      } else {
        emit(AuthenticatedErrors(message: e.message ?? 'Login failed'));
      }
    } catch (e) {
      emit(AuthenticatedErrors(
          message: 'Something went wrong: ${e.toString()}'));
    }
  }

  Future<void> _checkLoginStatus(
      CheckLoginStatusEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await Future.delayed(Duration(seconds: 5), () async {
        final user = await _authRepository.getCurrentUser();
        if (user != null) {
          final trainer = await _authRepository.getdetails(user.uid);
          emit(Authenticated(user: user, info: trainer));
          return;
        } else {
          emit(UnAuthenticated());
        }
      });
    } catch (e) {
      emit(AuthenticatedErrors(message: e.toString()));
    }
  }

  Future _signUp(SignUpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final user = await _authRepository.signUpUser(event.user);
      if (user != null) {
        emit(Authenticated(user: user));
      } else {
        emit(UnAuthenticated());
      }
    } catch (e) {
      if (e is FirebaseAuthException) {
        String errorMessage;
        switch (e.code) {
          case 'email-already-in-use':
            errorMessage = 'This email is already registered.';
            break;
          case 'invalid-email':
            errorMessage = 'Please enter a valid email address.';
            break;
          case 'weak-password':
            errorMessage = 'Password should be at least 6 characters.';
            break;
          default:
            errorMessage = 'Something went wrong. Please try again.';
        }
        emit(AuthenticatedErrors(message: errorMessage));
      }
    }
  }
}
